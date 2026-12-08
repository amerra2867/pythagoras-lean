/-
  A coordinate proof of the Pythagorean theorem in Lean 4.

  Lean version: 4.35.0-rc2
  Dependencies: none (Lean 4 core only, no Mathlib).

  The theorem is stated for integer coordinates. The Euclidean
  statement follows by clearing denominators (rational coordinates)
  and by continuity (real coordinates), as the README explains.
-/

namespace Pythagoras

/-- The square of an integer. -/
def sq (n : Int) : Int := n * n

/--
Expanding a square of a difference:
`(a - b)^2 = a^2 + b^2 - a*b - a*b`.
-/
theorem sq_sub (a b : Int) :
    sq (a - b) = sq a + sq b - a*b - a*b := by
  simp [sq, Int.sub_eq_add_neg, Int.mul_add, Int.mul_comm,
        Int.mul_neg]
  ac_rfl

/--
Pythagoras for integer coordinates.

Place the right angle at the origin `A = (0, 0)`, one leg ending at
`B = (p, q)`, the other at `C = (r, s)`. The hypothesis
`p*r + q*s = 0` is the dot product condition: `AB` is perpendicular
to `AC`.

The conclusion says `|BC|^2 = |AB|^2 + |AC|^2`.
-/
theorem pythagoras_int (p q r s : Int) (h : p*r + q*s = 0) :
    sq (p - r) + sq (q - s) = (sq p + sq q) + (sq r + sq s) := by
  rw [sq_sub p r, sq_sub q s]
  omega

/-- A concrete 3-4-5 style check: `B = (3,4)`, `C = (-4,3)`. -/
example : (3 : Int) * (-4) + 4 * 3 = 0 := by decide

example :
    sq (3 - (-4)) + sq (4 - 3) =
      (sq 3 + sq 4) + (sq (-4) + sq 3) := by
  rw [pythagoras_int 3 4 (-4) 3 (by decide)]

-- The proof uses no `sorry`.  This command prints the axioms of the
-- main theorem: only Lean's core `propext` and `Quot.sound` appear.
#print axioms pythagoras_int

end Pythagoras
