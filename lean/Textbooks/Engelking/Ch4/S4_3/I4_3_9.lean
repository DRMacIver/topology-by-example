import Engelking.Glossary.Ch4

open Set Topology Filter

namespace Engelking

universe u

/-- Helper: the set of points that are arbitrarily close to the tail `{s i : i ≥ n}` (w.r.t. `ρ`).
It is closed in `metricTopology ρ`, contains the tail, and its diameter tends to `0` for a Cauchy `s`. -/
private def tailClos {X : Type u} (ρ : X → X → ℝ) (s : ℕ → X) (n : ℕ) : Set X :=
  {y | ∀ ε : ℝ, 0 < ε → ∃ i, n ≤ i ∧ ρ y (s i) < ε}

private theorem tailClos_isClosed {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (s : ℕ → X)
    (n : ℕ) : @IsClosed X (metricTopology ρ) (tailClos ρ s n) := by
  obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
  have hopen : @IsOpen X (metricTopology ρ) (tailClos ρ s n)ᶜ := by
    rw [isOpen_metricTopology_iff]
    intro x hx
    simp only [tailClos, mem_compl_iff, mem_ofPred_eq, not_forall, not_exists, not_and,
      not_lt] at hx
    obtain ⟨ε, hε, hall⟩ := hx
    refine ⟨ε / 2, by linarith, fun y hy hyF => ?_⟩
    have hyF' : ∀ e : ℝ, 0 < e → ∃ i, n ≤ i ∧ ρ y (s i) < e := hyF
    obtain ⟨i, hi, hyi⟩ := hyF' (ε / 2) (by linarith)
    have h1 := htri x y (s i)
    have h2 := hall i hi
    linarith
  exact @IsClosed.mk X (metricTopology ρ) (tailClos ρ s n) hopen

private theorem tailClos_nonempty {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (s : ℕ → X)
    (n : ℕ) : (tailClos ρ s n).Nonempty := by
  obtain ⟨⟨hrefl, _, _, _⟩, _⟩ := hρ
  exact ⟨s n, fun ε hε => ⟨n, le_rfl, by rw [hrefl]; exact hε⟩⟩

/-- Engelking 4.3.9. A metric `ρ` on `X` is complete exactly when every decreasing sequence of
non-empty `ρ`-closed sets whose diameters tend to `0` has non-empty intersection (Cantor's
characterisation of completeness). -/
theorem isCompleteMetric_iff_cantor_closed_diam_tendsto_zero {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) :
    IsCompleteMetric ρ ↔
      ∀ F : ℕ → Set X, (∀ n, (F n).Nonempty) → (∀ n, @IsClosed X (metricTopology ρ) (F n)) →
        (∀ n, F (n + 1) ⊆ F n) → Filter.Tendsto (fun n => diam ρ (F n)) Filter.atTop (𝓝 0) →
        (⋂ n, F n).Nonempty := by
  constructor
  · -- Complete implies Cantor: pick `x n ∈ F n`; the picked sequence is Cauchy, its limit lies in
    -- every `F n` because the `F n` are closed.
    intro hcomp F hne hcl hdec hdiam
    choose x hx using hne
    have hanti : Antitone F := antitone_nat_of_succ_le fun n => hdec n
    have hcauchy : IsCauchySeqMetric ρ x := by
      intro ε hε
      obtain ⟨N, hN⟩ := eventually_atTop.1
        (ENNReal.tendsto_nhds_zero.1 hdiam (ENNReal.ofReal ε) (ENNReal.ofReal_pos.2 hε))
      refine ⟨N, fun i hi => ?_⟩
      have hin : ENNReal.ofReal (ρ (x i) (x N)) ≤ ⨆ y ∈ F N, ENNReal.ofReal (ρ (x i) y) :=
        le_iSup₂ (f := fun y (_ : y ∈ F N) => ENNReal.ofReal (ρ (x i) y)) (x N) (hx N)
      have h1 : ENNReal.ofReal (ρ (x i) (x N)) ≤ diam ρ (F N) := by
        unfold diam
        exact le_iSup₂_of_le (x i) (hanti hi (hx i)) hin
      exact (ENNReal.ofReal_le_ofReal_iff hε.le).1 (h1.trans (hN N le_rfl))
    obtain ⟨p, hp⟩ := hcomp x hcauchy
    have hp' : Tendsto (fun i => ρ p (x i)) atTop (𝓝 0) := hp
    refine ⟨p, mem_iInter.2 fun n => ?_⟩
    by_contra hpn
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 ((hcl n).isOpen_compl) p hpn
    obtain ⟨i, hi1, hi2⟩ := ((hp'.eventually (gt_mem_nhds hr)).and (eventually_ge_atTop n)).exists
    exact hball (x i) hi1 (hanti hi2 (hx i))
  · -- Cantor implies complete: apply the hypothesis to the closures of the tails of a Cauchy sequence.
    intro hcant s hs
    have hcl : ∀ n, @IsClosed X (metricTopology ρ) (tailClos ρ s n) :=
      fun n => tailClos_isClosed hρ s n
    have hne : ∀ n, (tailClos ρ s n).Nonempty := fun n => tailClos_nonempty hρ s n
    obtain ⟨⟨hrefl, hnn, hsymm, htri⟩, _⟩ := hρ
    have hdec : ∀ n, tailClos ρ s (n + 1) ⊆ tailClos ρ s n := fun n y hy ε hε => by
      obtain ⟨i, hi, h⟩ := hy ε hε
      exact ⟨i, (Nat.le_succ n).trans hi, h⟩
    have hdiam : Filter.Tendsto (fun n => diam ρ (tailClos ρ s n)) Filter.atTop (𝓝 0) := by
      refine ENNReal.tendsto_nhds_zero.2 fun δ hδ => ?_
      obtain ⟨ε, hε, hεδ⟩ : ∃ ε : ℝ, 0 < ε ∧ ENNReal.ofReal (4 * ε) ≤ δ := by
        rcases eq_or_ne δ ⊤ with rfl | htop
        · exact ⟨1, one_pos, le_top⟩
        · refine ⟨δ.toReal / 8, div_pos (ENNReal.toReal_pos hδ.ne' htop) (by norm_num), ?_⟩
          calc ENNReal.ofReal (4 * (δ.toReal / 8)) ≤ ENNReal.ofReal δ.toReal :=
                ENNReal.ofReal_le_ofReal (by linarith [ENNReal.toReal_nonneg (a := δ)])
            _ = δ := ENNReal.ofReal_toReal htop
      obtain ⟨k, hk⟩ := hs ε hε
      refine eventually_atTop.2 ⟨k, fun n hn => ?_⟩
      have hbound : diam ρ (tailClos ρ s n) ≤ ENNReal.ofReal (4 * ε) :=
        iSup₂_le fun y hy => iSup₂_le fun z hz => ENNReal.ofReal_le_ofReal ?_
      · exact hbound.trans hεδ
      obtain ⟨i, hi, hyi⟩ := hy ε hε
      obtain ⟨j, hj, hzj⟩ := hz ε hε
      have hij : ρ (s i) (s j) ≤ 2 * ε := by
        have h1 := htri (s i) (s k) (s j)
        have h2 := hk i (le_trans hn hi)
        have h3 := hk j (le_trans hn hj)
        have h4 := hsymm (s j) (s k)
        linarith
      have h1 := htri y (s i) z
      have h2 := htri (s i) (s j) z
      have h3 := hsymm z (s j)
      linarith
    obtain ⟨p, hp⟩ := hcant (tailClos ρ s) hne hcl hdec hdiam
    have hpn : ∀ n, p ∈ tailClos ρ s n := fun n => mem_iInter.1 hp n
    refine ⟨p, ?_⟩
    show Tendsto (fun i => ρ p (s i)) atTop (𝓝 0)
    refine tendsto_order.2 ⟨fun a ha => Filter.Eventually.of_forall fun i => ha.trans_le (hnn p (s i)),
      fun a ha => ?_⟩
    obtain ⟨k, hk⟩ := hs (a / 4) (by linarith)
    obtain ⟨i, hi, hpi⟩ := hpn k (a / 4) (by linarith)
    refine eventually_atTop.2 ⟨k, fun j hj => ?_⟩
    have h1 := htri p (s i) (s j)
    have h2 := hk i hi
    have h3 := hk j hj
    have h4 := hsymm (s j) (s k)
    have h5 := htri (s i) (s k) (s j)
    linarith

end Engelking
