import Engelking.Glossary.Ch4
open Set Topology
open Filter
namespace Engelking

universe u

/-- Engelking 4.3.11. If a metric `ρ` on `X` is complete, then for every closed subset `M` of `X`
the restricted metric on `M` is complete. -/
theorem isCompleteMetric_restrictMetric_of_isClosed {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hcomp : IsCompleteMetric ρ) (M : Set X)
    (hM : @IsClosed X (metricTopology ρ) M) :
    IsCompleteMetric (restrictMetric ρ M) := by
  have _hρ_used := hρ
  intro s hs
  -- The sequence `s` is Cauchy in the ambient metric as well, so it converges in `X`.
  have hcs : IsCauchySeqMetric ρ (fun i => (s i : X)) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hs ε hε
    exact ⟨k, fun i hi => hk i hi⟩
  obtain ⟨p, hp⟩ := hcomp (fun i => (s i : X)) hcs
  have hp' : Tendsto (fun i => ρ p (s i : X)) atTop (𝓝 0) := hp
  -- The limit lies in `M`, because `M` is closed.
  have hpM : p ∈ M := by
    by_contra hpn
    have hopen := isOpen_metricTopology_iff.mp hM.isOpen_compl
    obtain ⟨r, hr, hball⟩ := hopen p hpn
    have hev : ∀ᶠ i in atTop, ρ p (s i : X) < r := hp'.eventually (gt_mem_nhds hr)
    obtain ⟨i, hi⟩ := hev.exists
    exact hball (s i) hi (s i).2
  refine ⟨⟨p, hpM⟩, ?_⟩
  exact hp'

/-- Engelking 4.3.11. For an arbitrary metric `ρ` on `X`, if a subset `M` is complete in the
restricted metric, then `M` is closed in the topology induced by `ρ`. -/
theorem isClosed_of_isCompleteMetric_restrictMetric {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (M : Set X) (hM : IsCompleteMetric (restrictMetric ρ M)) :
    @IsClosed X (metricTopology ρ) M := by
  obtain ⟨⟨hrefl, hnonneg, hsymm, htri⟩, hzero⟩ := hρ
  -- We show the complement is open: a point outside `M` that is a limit of points of `M`
  -- would give a Cauchy sequence in `M`, whose limit in `M` must equal that point.
  have hopen : @IsOpen X (metricTopology ρ) Mᶜ := by
    rw [isOpen_metricTopology_iff]
    intro x hx
    by_contra hcon
    have hsel : ∀ n : ℕ, ∃ y, ρ x y < 1 / ((n : ℝ) + 1) ∧ y ∈ M := by
      intro n
      by_contra h'
      apply hcon
      exact ⟨1 / ((n : ℝ) + 1), by positivity, fun y hy hyM => h' ⟨y, hy, hyM⟩⟩
    choose y hy using hsel
    let s : ℕ → M := fun n => ⟨y n, (hy n).2⟩
    have hcauchy : IsCauchySeqMetric (restrictMetric ρ M) s := by
      intro ε hε
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
      refine ⟨k, fun i hi => ?_⟩
      have hik : 1 / ((i : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) := by
        apply one_div_le_one_div_of_le
        · positivity
        · have : (k : ℝ) ≤ i := by exact_mod_cast hi
          linarith
      have h1 := (hy i).1
      have h2 := (hy k).1
      have h3 := htri (y i) x (y k)
      rw [hsymm (y i) x] at h3
      show ρ (y i) (y k) ≤ ε
      linarith
    obtain ⟨p, hp⟩ := hM s hcauchy
    have hp' : Tendsto (fun i => ρ (p : X) (y i)) atTop (𝓝 0) := hp
    have hkey : ∀ ε : ℝ, 0 < ε → ρ x p < ε := by
      intro ε hε
      have hA : ∀ᶠ i in atTop, ρ (p : X) (y i) < ε / 2 :=
        hp'.eventually (gt_mem_nhds (half_pos hε))
      have hB : ∀ᶠ i : ℕ in atTop, 1 / ((i : ℝ) + 1) < ε / 2 :=
        tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε))
      obtain ⟨i, hi1, hi2⟩ := (hA.and hB).exists
      have h1 := (hy i).1
      have h3 := htri x (y i) (p : X)
      rw [hsymm (y i) (p : X)] at h3
      linarith
    have hx0 : ρ x p = 0 := by
      by_contra hne
      have hpos : 0 < ρ x p := lt_of_le_of_ne (hnonneg x p) (Ne.symm hne)
      exact lt_irrefl _ (hkey _ hpos)
    have hxp : x = (p : X) := hzero x p hx0
    have hxM : x ∈ M := by
      rw [hxp]
      exact p.2
    exact hx hxM
  exact (@isOpen_compl_iff X M (metricTopology ρ)).mp hopen

end Engelking
