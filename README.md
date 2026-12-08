# Pythagoras in Lean 4

A coordinate proof of the Pythagorean theorem, checked by Lean 4 with no
Mathlib and no `sorry`.

## The statement

Place the right angle at the origin `A = (0, 0)`. Let one leg end at
`B = (p, q)` and the other at `C = (r, s)`. The two legs are perpendicular
exactly when their dot product is zero:

```
p*r + q*s = 0
```

The theorem says that the square on the hypotenuse equals the sum of the
squares on the legs:

```
|BC|^2 = |AB|^2 + |AC|^2
```

which, in coordinates, is

```
(p - r)^2 + (q - s)^2 = (p^2 + q^2) + (r^2 + s^2)
```

The Lean theorem is `Pythagoras.pythagoras_int` in `Pythagoras.lean`.

## Why the coordinates are integers

Lean 4 core has `Int`, but it does not ship the real numbers; those live in
Mathlib. The proof below is the algebraic heart of Pythagoras and it works
over the integers. The Euclidean statement follows in two standard steps,
which this repository states for the reader but does not formalize:

1. Rational coordinates: multiply all coordinates by a common denominator.
   The identity is polynomial, so it is unchanged by scaling. A rational
   right triangle therefore becomes an integer one.
2. Real coordinates: both sides of the identity are continuous functions of
   the coordinates, and the rational points are dense in the plane. A real
   right triangle is a limit of rational ones, so the identity holds in the
   limit.

No Mathlib is needed for the checked part, which keeps the build small and
fast.

## Versions and how to check it

- Lean: `4.35.0-rc2` (pinned in `lean-toolchain`)
- Mathlib: not used
- Command: `lake build` (or `lean Pythagoras.lean`)

A successful build ends with `Build completed successfully`. The final
`#print axioms pythagoras_int` line reports:

```
'Pythagoras.pythagoras_int' depends on axioms: [propext, Quot.sound]
```

Those are Lean's core axioms (propositional extensionality and quotient
soundness), not new assumptions. There is no `sorry` and no `axiom`
declaration in the file.

## The proof, step by step

1. Define `sq n = n * n`. This is just notation for readability.
2. Prove `sq_sub`: `(a - b)^2 = a^2 + b^2 - a*b - a*b`. The proof rewrites
   subtraction as adding a negative, distributes multiplication over
   addition, and then closes the resulting rearrangement with `ac_rfl`,
   which proves equalities that differ only by associativity and
   commutativity.
3. Apply `sq_sub` to both coordinates of the hypotenuse:
   `(p - r)^2` and `(q - s)^2`.
4. Add the two expansions. The left side now contains the cross terms
   `-p*r - p*r` and `-q*s - q*s`. The hypothesis `p*r + q*s = 0` says those
   cross terms cancel in pairs, so the left side equals
   `p^2 + q^2 + r^2 + s^2`, which is the right side.
5. `omega` finishes the arithmetic. It treats each product such as `p*r` as
   an indivisible integer, and solves the resulting linear system using the
   hypothesis. This is why the proof stays short without a general ring
   tactic.
6. A concrete check follows: `B = (3, 4)` and `C = (-4, 3)` satisfy
   `3*(-4) + 4*3 = 0`, and the theorem gives `7^2 + 1^2 = (3^2 + 4^2) +
   ((-4)^2 + 3^2)`, that is, `50 = 50`.

## Lean for beginners

Lean is a proof assistant: a programming language in which you can also
state mathematical claims and prove them, with a small trusted kernel
checking every step.

- Propositions are types. A theorem is a term whose type is the statement
  being proved. This is the Curry-Howard correspondence.
- A definition such as `sq` is ordinary functional code. The kernel checks
  that it terminates and is well typed.
- Tactics are programs that build proof terms. `simp` rewrites with known
  equalities, `rw` replaces a subterm using a theorem, `ac_rfl` proves
  associative and commutative rearrangements, and `omega` decides linear
  integer arithmetic.
- The kernel is the final judge. However clever a tactic is, it can only
  produce a term that the kernel accepts. `sorry` is a deliberate hole that
  makes Lean accept a proof it did not check, so a serious development
  avoids it.
- Mathlib is Lean's large community library of mathematics. This project
  does not use it, so the proof only relies on Lean core.

## Where Lean is used beyond this example

- Research mathematics: the Mathlib library, the Liquid Tensor Experiment,
  sphere eversion, and current efforts to formalize Fermat's Last Theorem.
- Software and protocol verification: Lean is used to model and verify
  smart contracts, distributed protocols, and security-sensitive code,
  including work on verifying zero-knowledge circuits and cryptographic
  constructions.
- Hardware and systems: formal models of processors and concurrency,
  checked against Lean's kernel.
- AI for mathematics: Lean is the proof language of systems such as
  AlphaProof and of datasets and tools for automated theorem proving, where
  a machine-checked proof is the ground truth.
- Teaching: Lean and the Natural Number Game are used to teach proof and
  discrete mathematics with immediate feedback from the checker.

## Files

- `Pythagoras.lean`: the definitions, the proof, a concrete example, and the
  axiom check.
- `lakefile.lean`: the Lake build definition.
- `lean-toolchain`: the pinned Lean version.
