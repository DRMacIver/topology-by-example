import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A version of the closure formula for `uniformTopology`, phrased with `ε`. -/
private lemma mem_closure_uniformTopology_iff' (A : Set C(X, ℝ)) (f : C(X, ℝ)) :
    f ∈ @closure C(X, ℝ) (uniformTopology X) A ↔
      ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε := by
  rw [closure_uniformTopology]
  constructor
  · rintro ⟨fi, hA, hlim⟩ ε hε
    obtain ⟨k, hk⟩ := hlim ε hε
    exact ⟨fi k, hA k, fun x => hk x k le_rfl⟩
  · intro h
    choose g hgA hg using fun n : ℕ => h (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨g, hgA, ?_⟩
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun x i hi => ?_⟩
    have hNi : (N : ℝ) ≤ i := by exact_mod_cast hi
    have hle : (1 : ℝ) / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact ((hg i x).trans_le hle).trans hN

/-- Some ball `U_i` has radius below any prescribed positive number. -/
private lemma exists_pnat_one_div_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ+, 1 / ((i : ℕ) : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n.succPNat, by simpa using hn⟩

private lemma mem_uniformBall_self (f : C(X, ℝ)) (i : ℕ+) : f ∈ uniformBall f i := by
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  refine ⟨1 / (2 * ((i : ℕ) : ℝ)), one_div_lt_one_div_of_lt hi (by linarith), fun x => ?_⟩
  rw [sub_self, abs_zero]
  exact one_div_pos.2 (by linarith)

private lemma isOpen_uniformBall (f : C(X, ℝ)) (i : ℕ+) :
    IsOpen[uniformTopology X] (uniformBall f i) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro g hg
  rw [mem_closure_uniformTopology_iff'] at hg
  intro hmem
  obtain ⟨a, ha, hga⟩ := hmem
  have hpos : 0 < (1 / ((i : ℕ) : ℝ) - a) / 2 := by linarith
  obtain ⟨h, hh, hgh⟩ := hg _ hpos
  apply hh
  refine ⟨a + (1 / ((i : ℕ) : ℝ) - a) / 2, by linarith, fun x => ?_⟩
  have h1 := hga x
  have h2 := hgh x
  have h3 := abs_sub_le (f x) (g x) (h x)
  linarith

/-- Engelking 2.6.D.uniform-base. For every `f` in `ℝ^X`, the balls `U_i(f)` (with `i` a positive
integer) form a base at `f` for the topology of uniform convergence on `ℝ^X`. -/
theorem uniformBall_isBaseAt (f : C(X, ℝ)) :
    @IsBaseAt C(X, ℝ) (uniformTopology X) f (Set.range (uniformBall f)) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  refine ⟨?_, ?_⟩
  · rintro U ⟨i, rfl⟩
    exact ⟨isOpen_uniformBall f i, mem_uniformBall_self f i⟩
  · intro V hV
    obtain ⟨hVo, hfV⟩ := hV
    obtain ⟨i, hi⟩ : ∃ i : ℕ+, uniformBall f i ⊆ V := by
      by_contra hno
      have hno' : ∀ i : ℕ+, ∃ g, g ∈ uniformBall f i ∧ g ∉ V := fun i =>
        by_contra fun h => hno ⟨i, fun g hg => by_contra fun hgV => h ⟨g, hg, hgV⟩⟩
      have hcl : f ∈ @closure C(X, ℝ) (uniformTopology X) Vᶜ := by
        rw [mem_closure_uniformTopology_iff']
        intro ε hε
        obtain ⟨i, hi⟩ := exists_pnat_one_div_lt hε
        obtain ⟨g, hg, hgV⟩ := hno' i
        obtain ⟨a, ha, hfa⟩ := hg
        exact ⟨g, hgV, fun x => lt_trans (hfa x) (lt_trans ha hi)⟩
      obtain ⟨y, hyV, hyc⟩ := mem_closure_iff_nhds.1 hcl V (hVo.mem_nhds hfV)
      exact hyc hyV
    exact ⟨uniformBall f i, ⟨i, rfl⟩, mem_uniformBall_self f i, hi⟩

end Engelking
