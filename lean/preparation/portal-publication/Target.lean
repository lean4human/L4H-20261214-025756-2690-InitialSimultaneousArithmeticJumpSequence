import Mathlib.Data.Nat.Totient
import Mathlib.NumberTheory.Divisors

open scoped BigOperators

def a056777Sigma (n : ℕ) : ℕ := ∑ d ∈ n.divisors, d

def a056777Member (n : ℕ) : Prop :=
  1 < n ∧ ¬ n.Prime ∧ (n + 12).totient = n.totient + 12 ∧
  a056777Sigma (n + 12) = a056777Sigma n + 12

def a056777PrimeQuartet (p : ℕ) : Prop :=
  p.Prime ∧ (p + 2).Prime ∧ (p + 6).Prime ∧ (p + 8).Prime

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n ≤ 3061962209 →
    (a056777Member n ↔ n ∈ [65, 209, 11009, 38009, 680609, 2205209, 3515609, 4347209, 10595009, 12006209, 31979009, 89019209, 169130009, 244766009, 247590209, 258084209, 325622009, 357777209, 377330609, 441630209, 496175609, 640343009, 1006475609, 1214174009, 1917126209, 2636309009, 3061962209])
