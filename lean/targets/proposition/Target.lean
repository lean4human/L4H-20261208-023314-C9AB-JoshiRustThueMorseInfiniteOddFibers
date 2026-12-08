import Mathlib

/-- The zero-indexed Thue–Morse letter is the parity of the binary digits. -/
def ThueMorseOddFibers.word : Nat → Bool :=
  Nat.binaryRec false fun bit _ parity => bit != parity

/-- A monochromatic arithmetic progression of length `L` and difference `d` from `s`. -/
def ThueMorseOddFibers.monochromatic (d s L : Nat) : Prop :=
  ∀ j < L, word (s + j * d) = word s

/-- The length `n` is attained and bounds every monochromatic progression of difference `d`. -/
def ThueMorseOddFibers.exactMax (d n : Nat) : Prop :=
  (∃ s, monochromatic d s n) ∧ ∀ s L, monochromatic d s L → L ≤ n

/-- Joshi–Rust, arXiv:2501.05830v2, Question 3.7, second clause. -/
def wishpool_target_prop : Prop :=
  Set.Infinite {n : Nat |
    Set.Infinite {d : Nat | 0 < d ∧ Odd d ∧ ThueMorseOddFibers.exactMax d n}}
