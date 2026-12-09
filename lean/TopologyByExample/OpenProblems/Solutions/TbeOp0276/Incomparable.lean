/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0276.MultiRecursion
public import TopologyByExample.Theorems.OKUltrafilters

/-!
# Finitely many Rudin–Keisler incomparable OK ultrafilters

For every `n` we build `n` OK ultrafilters `u 0, …, u (n-1)` on a countable set, none of which is an
image of another: `(u j).map f ≠ u i` for all `i ≠ j` and all maps `f`. Simon proved much more
(continuum-to-the-continuum many pairwise Rudin–Keisler incomparable `ℵ₁`-OK points, in
P. Simon, *Applications of independent linked families*, 1985, which we have not read); the finite
statement suffices for embedding finite partial orders, as in Poliakov and Saveliev, *On embedding
of partially ordered sets in (βω, ≤RK)*, arXiv:2511.19354 (preprint), Theorem 3.

The construction runs Kunen's linked-family recursion (as formalised in
`TopologyByExample.Theorems.LinkedFilterRecursion`) for `n` filters simultaneously, through the
multi-filter recursion of `MultiRecursion`. Besides the OK requirements of each coordinate, a
requirement `(f, i, j)` with `i ≠ j` is met as follows (our own argument). Take an unused column
`y` and two rows `x₁ ≠ x₂`; the matrix sets `S₁ = A x₁ y 1` and `S₂ = A x₂ y 1` can each be added
to the `i`-th filter, and `S₁ ∩ S₂` is finite. Decide `f⁻¹ S₁` in the `j`-th filter: if its
complement can be added, add `S₁` to the `i`-th filter and the complement to the `j`-th one.
Otherwise add `f⁻¹ S₁` and decide `f⁻¹ S₂` likewise; if `f⁻¹ S₂` must be added as well, the
`j`-th filter contains the preimage of the finite set `S₁ ∩ S₂`, so the image of the eventual
ultrafilter is principal and differs from the free `i`-th ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- A pair of filters witnesses that the image of the second along `f` differs from the first. -/
def KillHandled (f : α → α) (F G : Filter α) : Prop :=
  (∃ S, S ∈ F ∧ (f ⁻¹' S)ᶜ ∈ G) ∨ ∃ s : Set α, s.Finite ∧ f ⁻¹' s ∈ G

/-- Being killed survives strengthening both filters. -/
theorem KillHandled.mono {f : α → α} {F G F' G' : Filter α} (h : KillHandled f F G)
    (hF : F' ≤ F) (hG : G' ≤ G) : KillHandled f F' G' := by
  rcases h with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
  · exact Or.inl ⟨S, hF hS, hG hS'⟩
  · exact Or.inr ⟨s, hs, hG hs'⟩

/-- A one-column, one-row pattern of degree one. -/
def cell (x y : ι) : Pattern ι :=
  ⟨{y}, fun _ ↦ {x}, fun _ ↦ 1, fun _ _ ↦ by simp⟩

/-- The realization of a one-cell pattern is the matrix entry. -/
theorem cell_realization (A : ι → ι → ℕ → Set α) (x y : ι) :
    (cell x y).realization A = A x y 1 := by
  ext z
  simp [cell, Pattern.realization]

/-- Removing finitely many columns in two rounds. -/
theorem diff_diff_finset [DecidableEq ι] (K : Set ι) (D₁ D₂ : Finset ι) :
    (K \ (D₁ : Set ι)) \ (D₂ : Set ι) = K \ ((D₁ ∪ D₂ : Finset ι) : Set ι) := by
  rw [Finset.coe_union, sdiff_sdiff]

/-- A requirement `(f, i, j)` can be met at the cost of finitely many columns. -/
theorem Independent.kill {A : ι → ι → ℕ → Set α}
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) {F G : Filter α} {K : Set ι} (hF : Independent A F K)
    (hG : Independent A G K) {y : ι} (hy : y ∈ K) (f : α → α) :
    ∃ F' G' : Filter α, ∃ D : Finset ι, F' ≤ F ∧ G' ≤ G ∧ (D : Set ι) ⊆ K ∧
      Independent A F' (K \ D) ∧ Independent A G' (K \ D) ∧ KillHandled f F' G' := by
  classical
  have hcell (x : ι) : Independent A (F ⊓ 𝓟 (A x y 1)) (K \ {y}) := by
    have h := hF.extend_pattern (cell x y) (by simpa [cell] using hy)
    rw [cell_realization] at h
    simpa [cell] using h
  have hinter : (A x₁ y 1 ∩ A x₂ y 1).Finite := by
    apply (hfinite y 1 {x₁, x₂} (by simp [hx])).subset
    intro z hz
    simp only [Finset.mem_insert, Finset.mem_singleton, mem_iInter]
    rintro x (rfl | rfl)
    · exact hz.1
    · exact hz.2
  have hsub (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ {y} := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (by simp [show z = y from h])⟩
  have hsub' (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ D := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (Finset.mem_insert_of_mem h)⟩
  have hins {D : Finset ι} (hD : (D : Set ι) ⊆ K) : ((insert y D : Finset ι) : Set ι) ⊆ K := by
    rw [Finset.coe_insert]
    exact insert_subset hy hD
  obtain ⟨G₁, D₁, hG₁G, hD₁K, hG₁, h₁⟩ := hG.decide (f ⁻¹' A x₁ y 1)
  rcases h₁ with h₁ | h₁
  · obtain ⟨G₂, D₂, hG₂G₁, hD₂K, hG₂, h₂⟩ := hG₁.decide (f ⁻¹' A x₂ y 1)
    have hD : ((D₁ ∪ D₂ : Finset ι) : Set ι) ⊆ K := by
      rw [Finset.coe_union]
      exact union_subset hD₁K fun z hz ↦ (hD₂K hz).1
    rw [diff_diff_finset] at hG₂
    rcases h₂ with h₂ | h₂
    · refine ⟨F, G₂, D₁ ∪ D₂, le_rfl, hG₂G₁.trans hG₁G, hD, hF.restrict sdiff_subset, hG₂,
        Or.inr ⟨_, hinter, ?_⟩⟩
      rw [preimage_inter]
      exact inter_mem (hG₂G₁ h₁) h₂
    · refine ⟨F ⊓ 𝓟 (A x₂ y 1), G₂, insert y (D₁ ∪ D₂), inf_le_left, hG₂G₁.trans hG₁G,
        hins hD, (hcell x₂).restrict (hsub _), hG₂.restrict (hsub' _),
        Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₂⟩⟩
  · exact ⟨F ⊓ 𝓟 (A x₁ y 1), G₁, insert y D₁, inf_le_left, hG₁G, hins hD₁K,
      (hcell x₁).restrict (hsub _), hG₁.restrict (hsub' _),
      Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₁⟩⟩

/-- The requirements: an OK requirement for one coordinate, or a pair of coordinates and a map. -/
abbrev Req (n : ℕ) (α : Type) : Type :=
  Option ((Fin n × (ℕ → Set α)) ⊕ ((α → α) × Fin n × Fin n))

/-- When a family of filters has handled a requirement. -/
def ReqHandled (ι : Type) {n : ℕ} : Req n α → (Fin n → Filter α) → Prop
  | none, _ => True
  | some (Sum.inl (i, U)), F => SequenceHandled ι (F i) (decreasingSequence U)
  | some (Sum.inr (f, i, j)), F => i ≠ j → KillHandled f (F i) (F j)

/-- Handling survives strengthening every coordinate. -/
theorem ReqHandled.mono {n : ℕ} (r : Req n α) (F G : Fin n → Filter α)
    (h : ReqHandled ι r F) (hGF : ∀ k, G k ≤ F k) : ReqHandled ι r G := by
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · trivial
  · exact SequenceHandled.mono h (hGF i)
  · exact fun hij ↦ (h hij).mono (hGF i) (hGF j)

/-- Each requirement can be handled at the cost of finitely many columns. -/
theorem reqStep {n : ℕ} {A : ι → ι → ℕ → Set α} (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) (r : Req n α) (F : Fin n → Filter α) (K : Set ι)
    (hF : ∀ k, Independent A (F k) K) (hK : K.Nonempty) :
    ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent A (G k) (K \ D)) ∧ ReqHandled ι r G := by
  classical
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k, trivial⟩
  · obtain ⟨G', D, hG'F, hDK, hG', hU⟩ := (hF i).handleSequence hmono hfinite hK
      (decreasingSequence U) (decreasingSequence_antitone U)
    refine ⟨fun k ↦ if k = i then G' else F k, D, fun k ↦ ?_, hDK, fun k ↦ ?_, ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa using hG'F
      · simp [hk]
    · by_cases hk : k = i
      · subst hk; simpa using hG'
      · simpa [hk] using (hF k).restrict sdiff_subset
    · simpa [ReqHandled] using hU
  · by_cases hij : i = j
    · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k,
        fun h ↦ (h hij).elim⟩
    obtain ⟨y, hy⟩ := hK
    obtain ⟨F', G', D, hF'F, hG'G, hDK, hF', hG', hkill⟩ :=
      Independent.kill hfinite hx (hF i) (hF j) hy f
    refine ⟨fun k ↦ if k = i then F' else if k = j then G' else F k, D, fun k ↦ ?_, hDK,
      fun k ↦ ?_, fun _ ↦ ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa using hF'F
      · by_cases hk' : k = j
        · subst hk'; simpa [hk] using hG'G
        · simp [hk, hk']
    · by_cases hk : k = i
      · subst hk; simpa using hF'
      · by_cases hk' : k = j
        · subst hk'; simpa [hk] using hG'
        · simpa [hk, hk'] using (hF k).restrict sdiff_subset
    · simpa [Ne.symm hij] using hkill

/-- Countably many sets carry at most continuum many self-maps. -/
theorem selfMaps_cardinal_le [Countable α] : #(α → α) ≤ 𝔠 := by
  have hinj : Function.Injective (fun g : α → α ↦ {z : α × α | z.2 = g z.1}) := by
    intro g h hgh
    funext a
    have h1 : (a, g a) ∈ {z : α × α | z.2 = g z.1} := rfl
    rw [show {z : α × α | z.2 = g z.1} = {z | z.2 = h z.1} from hgh] at h1
    exact h1
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  exact power_le_power_left two_ne_zero mk_le_aleph0 |>.trans (by simp)

/-- The requirements have at most continuum many members. -/
theorem req_cardinal_le [Countable α] (n : ℕ) : #(Req n α) ≤ 𝔠 := by
  have hfin : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have h1 : #(Fin n × (ℕ → Set α)) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' hfin sequences_cardinal_le).trans (by simp)
  have h2 : #((α → α) × Fin n × Fin n) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' selfMaps_cardinal_le (mul_le_mul' hfin hfin)).trans (by simp)
  rw [mk_option, mk_sum, lift_id, lift_id]
  exact (add_le_add (add_le_add h1 h2) (one_le_aleph0.trans aleph0_le_continuum)).trans
    (by simp)

/-- Some surjection schedules every requirement at some stage. -/
theorem exists_req_schedule [Countable α] (n : ℕ) :
    ∃ e : Stage → Req n α, Function.Surjective e := by
  have h : #(Req n α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using req_cardinal_le (α := α) n
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix over a free filter produces any finite
number of OK ultrafilters, none of which is an image of another. -/
theorem exists_ok_incomparable [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hfree : F ≤ cofinite) (hι : #ι = 𝔠) (n : ℕ) :
    ∃ u : Fin n → Ultrafilter α, (∀ i, (u i : Filter α) ≤ F) ∧ (∀ i, IsOKUltrafilter ι (u i)) ∧
      ∀ i j, i ≠ j → ∀ f : α → α, (u j).map f ≠ u i := by
  have hnt : Nontrivial ι := by
    rw [← one_lt_iff_nontrivial, hι]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne ι
  obtain ⟨e, he⟩ := exists_req_schedule (α := α) n
  let p : MultiProgramme n ι α (Req n α) := ⟨A, F, hF, hι, e, ReqHandled ι, ReqHandled.mono,
    fun r G K hG hK ↦ reqStep hmono hfinite hx r G K hG hK⟩
  let u : Fin n → Ultrafilter α := fun i ↦ @Ultrafilter.of _ (p.result i) (p.result_neBot i)
  have hu (i : Fin n) : (u i : Filter α) ≤ p.result i :=
    @Ultrafilter.of_le _ (p.result i) (p.result_neBot i)
  have huF (i : Fin n) : (u i : Filter α) ≤ F := (hu i).trans (p.result_le_initial i)
  refine ⟨u, huF, fun i U hU ↦ ?_, fun i j hij f hf ↦ ?_⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inl (i, U)))
    have hh : SequenceHandled ι (u i : Filter α) (decreasingSequence U) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact this.mono (hu i)
    rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
    · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
    · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
      intro z hz
      exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inr (f, i, j)))
    have hk : KillHandled f (u i : Filter α) (u j : Filter α) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact (this hij).mono (hu i) (hu j)
    rcases hk with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
    · rw [← hf] at hS
      exact compl_notMem (Ultrafilter.mem_map.mp hS) hS'
    · have hsi : s ∈ u i := by
        rw [← hf]
        exact Ultrafilter.mem_map.mpr hs'
      exact compl_notMem hsi (huF i (hfree hs.compl_mem_cofinite))

end TopologyByExample.OpenProblems.Solutions.TbeOp0276
