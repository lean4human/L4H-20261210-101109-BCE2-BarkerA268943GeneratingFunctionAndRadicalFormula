import Mathlib

def BarkerA268943.eventLabels (w : List (Fin 8)) : List (Fin 8) :=
  ((w.zip w.tail).filter (fun p => p.1 = p.2)).map Prod.snd

def BarkerA268943.Admissible {n : ℕ} (w : Fin n → Fin 8) : Prop :=
  (BarkerA268943.eventLabels (List.ofFn w)).IsChain (fun a b => b.val = (a.val + 1) % 8)

noncomputable def BarkerA268943.count (n : ℕ) : ℕ :=
  Nat.card {w : Fin n → Fin 8 // BarkerA268943.Admissible w}

def BarkerA268943.IsSourceSeries (F : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 F = 0 ∧
    ∀ (n : ℕ), 1 ≤ n → PowerSeries.coeff n F = (BarkerA268943.count n : ℚ)

def wishpool_target_prop : Prop :=
  (∃ (F : PowerSeries ℚ), BarkerA268943.IsSourceSeries F) ∧
  (∀ (F : PowerSeries ℚ), BarkerA268943.IsSourceSeries F →
    F = 8 * PowerSeries.X * (1 - 5 * PowerSeries.X - 7 * PowerSeries.X ^ 2) *
      ((1 - 7 * PowerSeries.X) *
        (1 - 6 * PowerSeries.X - 8 * PowerSeries.X ^ 2))⁻¹) ∧
  (∀ (n : ℕ), 1 ≤ n →
    (BarkerA268943.count n : ℝ) =
      (-272 * (7 : ℝ) ^ n +
        (153 - 37 * Real.sqrt 17) * (3 - Real.sqrt 17) ^ n +
        (3 + Real.sqrt 17) ^ n * (153 + 37 * Real.sqrt 17)) / 34)
