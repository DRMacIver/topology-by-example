/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Order.Zorn

/-!
# Maximal filters of closed unbounded sets over the countable ordinals

Let `f : X → ω₁` be a continuous unbounded map such that the preimages of the initial segments are
compact and have countable bases. We consider a maximal filter of closed unbounded subsets of `X`.
It is closed under countable intersections and under diagonal intersections. If `v x` is an open
neighbourhood of `x` for each `x` in a set `D` which meets all sets of the filter, then for all
points `z` of some set of the filter, the set of all `x ∈ D` with `z ∈ v x` still meets all sets of
the filter. The arguments are those of T. Eisworth and P. Nyikos, *First countable, countably
compact spaces and the continuum hypothesis*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.ThreadPFA

variable {X : Type} [TopologicalSpace X] {f : X → OmegaOne}

/-- A continuous unbounded map to the countable ordinals such that the preimages of the initial
segments are compact and have countable bases. -/
structure Layered (f : X → OmegaOne) : Prop where
  cont : Continuous f
  compact : ∀ α, IsCompact (f ⁻¹' Iic α)
  unbounded : ∀ α, ∃ x, α < f x
  base : ∀ α, ∃ B : Set (Set X), B.Countable ∧ (∀ W ∈ B, IsOpen W) ∧
    ∀ z, f z ≤ α → ∀ V, IsOpen V → z ∈ V → ∃ W ∈ B, z ∈ W ∧ W ⊆ V

/-- The values of the map on the set are unbounded. -/
def Unb (f : X → OmegaOne) (S : Set X) : Prop := ∀ α, ∃ x ∈ S, α < f x

omit [TopologicalSpace X] in
theorem Unb.mono {S T : Set X} (h : Unb f S) (hST : S ⊆ T) : Unb f T := fun α ↦
  let ⟨x, hx, h1⟩ := h α
  ⟨x, hST hx, h1⟩

/-- A sequence with increasing values has a cluster point, whose value is the supremum. -/
theorem Layered.exists_cluster (h : Layered f) {x : ℕ → X} (hx : StrictMono (f ∘ x)) :
    ∃ y, (∀ O, IsOpen O → y ∈ O → ∀ N, ∃ n ≥ N, x n ∈ O) ∧ (∀ n, f (x n) < f y) ∧
      ∀ β < f y, ∃ n, β < f (x n) := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range (f ∘ x))
  obtain ⟨y, -, hy⟩ := (h.compact β).exists_mapClusterPt (u := x) (f := atTop)
    (tendsto_principal.2 (.of_forall fun n ↦ hβ (mem_range_self n)))
  have h1 : ∀ O, IsOpen O → y ∈ O → ∀ N, ∃ n ≥ N, x n ∈ O := fun O hO hyO N ↦
    frequently_atTop.1 (mapClusterPt_iff_frequently.1 hy O (hO.mem_nhds hyO)) N
  refine ⟨y, h1, fun n ↦ ?_, fun β hβ ↦ ?_⟩
  · by_contra h2
    obtain ⟨m, hm, h3⟩ := h1 (f ⁻¹' Iio (f (x (n + 1)))) (isOpen_Iio.preimage h.cont)
      ((not_lt.1 h2).trans_lt (hx (Nat.lt_succ_self n))) (n + 1)
    exact absurd (hx.monotone hm) (not_le.2 h3)
  · obtain ⟨n, -, h2⟩ := h1 (f ⁻¹' Ioi β) (isOpen_Ioi.preimage h.cont) hβ 0
    exact ⟨n, h2⟩

omit [TopologicalSpace X] in
/-- A sequence with increasing values can be chosen in given unbounded sets. -/
theorem exists_climb {S : ℕ → X → Set X} (hS : ∀ n y, Unb f (S n y)) (h0 : Nonempty X)
    (α : OmegaOne) : ∃ x : ℕ → X, α < f (x 0) ∧ StrictMono (f ∘ x) ∧
      ∀ n, x (n + 1) ∈ S n (x n) := by
  obtain ⟨y⟩ := h0
  obtain ⟨x0, -, hx0⟩ := hS 0 y α
  choose g hg hg' using fun n y ↦ hS n y (f y)
  let x : ℕ → X := fun n ↦ Nat.rec x0 (fun n y ↦ g n y) n
  exact ⟨x, hx0, strictMono_nat_of_lt_succ fun n ↦ hg' n (x n), fun n ↦ hg n (x n)⟩

/-- A maximal filter of closed unbounded sets. -/
structure Big (f : X → OmegaOne) (F : Set (Set X)) : Prop where
  closed : ∀ A ∈ F, IsClosed A
  inter : ∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F
  unb : ∀ A ∈ F, Unb f A
  univ : Set.univ ∈ F
  max : ∀ C, IsClosed C → (∀ A ∈ F, Unb f (C ∩ A)) → C ∈ F

theorem Layered.exists_big (h : Layered f) : ∃ F, Big f F := by
  let 𝒮 : Set (Set (Set X)) := {F | (∀ A ∈ F, IsClosed A) ∧ (∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F) ∧
    (∀ A ∈ F, Unb f A) ∧ Set.univ ∈ F}
  have h0 : {Set.univ} ∈ 𝒮 := by
    refine ⟨fun A hA ↦ ?_, fun A hA B hB ↦ ?_, fun A hA α ↦ ?_, rfl⟩
    · rw [mem_singleton_iff.1 hA]
      exact isClosed_univ
    · rw [mem_singleton_iff.1 hA, mem_singleton_iff.1 hB, inter_self]
      rfl
    · rw [mem_singleton_iff.1 hA]
      obtain ⟨x, hx⟩ := h.unbounded α
      exact ⟨x, mem_univ x, hx⟩
  obtain ⟨F, -, hF⟩ := zorn_subset_nonempty 𝒮 (fun c hc hch hne ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro A ⟨s, hs, hA⟩
      exact (hc hs).1 A hA
    · rintro A ⟨s, hs, hA⟩ B ⟨t, ht, hB⟩
      rcases hch.total hs ht with h1 | h1
      · exact ⟨t, ht, (hc ht).2.1 A (h1 hA) B hB⟩
      · exact ⟨s, hs, (hc hs).2.1 A hA B (h1 hB)⟩
    · rintro A ⟨s, hs, hA⟩
      exact (hc hs).2.2.1 A hA
    · obtain ⟨s, hs⟩ := hne
      exact ⟨s, hs, (hc hs).2.2.2⟩) _ h0
  obtain ⟨h1, h2, h3, h4⟩ := hF.prop
  refine ⟨F, h1, h2, h3, h4, fun C hC hCF ↦ ?_⟩
  have h5 : F ∪ (fun A ↦ C ∩ A) '' F ∈ 𝒮 := by
    refine ⟨?_, ?_, ?_, .inl h4⟩
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact h1 A hA
      · exact hC.inter (h1 A hA)
    · rintro A (hA | ⟨A, hA, rfl⟩) B (hB | ⟨B, hB, rfl⟩)
      · exact .inl (h2 A hA B hB)
      · exact .inr ⟨A ∩ B, h2 A hA B hB, inter_left_comm C A B⟩
      · exact .inr ⟨A ∩ B, h2 A hA B hB, (inter_assoc C A B).symm⟩
      · exact .inr ⟨A ∩ B, h2 A hA B hB, inter_inter_distrib_left C A B⟩
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact h3 A hA
      · exact hCF A hA
  exact hF.le_of_ge h5 subset_union_left (.inr ⟨_, h4, inter_univ C⟩)

variable {F : Set (Set X)}

theorem Layered.nonempty (h : Layered f) : Nonempty X :=
  let ⟨x, _⟩ := h.unbounded ⊥
  ⟨x⟩

theorem Big.tail (hF : Big f F) (h : Layered f) (α : OmegaOne) : f ⁻¹' Ici α ∈ F := by
  refine hF.max _ (isClosed_Ici.preimage h.cont) fun A hA β ↦ ?_
  obtain ⟨x, hx, h1⟩ := hF.unb A hA (α ⊔ β)
  exact ⟨x, ⟨(le_max_left α β).trans h1.le, hx⟩, (le_max_right α β).trans_lt h1⟩

theorem Big.iInter (hF : Big f F) (h : Layered f) {A : ℕ → Set X} (hA : ∀ n, A n ∈ F) :
    ⋂ n, A n ∈ F := by
  refine hF.max _ (isClosed_iInter fun n ↦ hF.closed _ (hA n)) fun G hG α ↦ ?_
  have h1 : ∀ n, (⋂ i ≤ n, A i) ∩ G ∈ F := by
    intro n
    induction n with
    | zero => simpa using hF.inter _ (hA 0) _ hG
    | succ n ih =>
      have h2 : (⋂ i ≤ n + 1, A i) ∩ G = A (n + 1) ∩ ((⋂ i ≤ n, A i) ∩ G) := by
        ext x
        simp only [mem_inter_iff, mem_iInter, Nat.le_succ_iff]
        constructor
        · exact fun hx ↦ ⟨hx.1 _ (.inr rfl), fun i hi ↦ hx.1 i (.inl hi), hx.2⟩
        · rintro ⟨h3, h4, h5⟩
          refine ⟨fun i hi ↦ ?_, h5⟩
          rcases hi with hi | rfl
          · exact h4 i hi
          · exact h3
      rw [h2]
      exact hF.inter _ (hA _) _ ih
  obtain ⟨x, hx0, hx, hx1⟩ := exists_climb (f := f) (S := fun n _ ↦ (⋂ i ≤ n, A i) ∩ G)
    (fun n _ ↦ hF.unb _ (h1 n)) h.nonempty α
  obtain ⟨y, hy, hy1, -⟩ := h.exists_cluster hx
  refine ⟨y, ⟨mem_iInter.2 fun i ↦ ?_, ?_⟩, hx0.trans (hy1 0)⟩
  · by_contra h2
    obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ (hA i)).isOpen_compl h2 (i + 1)
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact h3 (mem_iInter₂.1 (hx1 m).1 i (by omega))
  · by_contra h2
    obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ hG).isOpen_compl h2 1
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact h3 (hx1 m).2

theorem Big.sInter (hF : Big f F) (h : Layered f) {𝒜 : Set (Set X)} (hc : 𝒜.Countable)
    (hA : 𝒜 ⊆ F) : ⋂₀ 𝒜 ∈ F := by
  rcases 𝒜.eq_empty_or_nonempty with rfl | hne
  · rw [sInter_empty]
    exact hF.univ
  · obtain ⟨A, rfl⟩ := hc.exists_eq_range hne
    rw [sInter_range]
    exact hF.iInter h fun n ↦ hA (mem_range_self n)

/-- The filter is closed under diagonal intersections. -/
theorem Big.diag (hF : Big f F) (h : Layered f) {A : OmegaOne → Set X} (hA : ∀ β, A β ∈ F) :
    {x | ∀ β < f x, x ∈ A β} ∈ F := by
  refine hF.max _ (isClosed_iff_clusterPt.2 fun x hx β hβ ↦ ?_) fun G hG α ↦ ?_
  · by_contra h1
    obtain ⟨y, ⟨h2, h3⟩, h4⟩ := mem_closure_iff.1 (mem_closure_iff_clusterPt.2 hx)
      ((A β)ᶜ ∩ f ⁻¹' Ioi β)
      ((hF.closed _ (hA β)).isOpen_compl.inter (isOpen_Ioi.preimage h.cont)) ⟨h1, hβ⟩
    exact h2 (h4 β h3)
  · obtain ⟨x, hx0, hx, hx1⟩ := exists_climb (f := f)
      (S := fun _ y ↦ ⋂₀ (A '' Iic (f y)) ∩ G) (fun _ y ↦ hF.unb _ (hF.inter _
        (hF.sInter h ((OmegaOne.countable_Iic _).image A) (by
          rintro _ ⟨β, -, rfl⟩
          exact hA β)) _ hG)) h.nonempty α
    obtain ⟨y, hy, hy1, hy2⟩ := h.exists_cluster hx
    refine ⟨y, ⟨fun β hβ ↦ ?_, ?_⟩, hx0.trans (hy1 0)⟩
    · by_contra h2
      obtain ⟨k, hk⟩ := hy2 β hβ
      obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ (hA β)).isOpen_compl h2 (k + 1)
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      exact h3 ((hx1 m).1 _ ⟨β, hk.le.trans (hx.monotone (by omega : k ≤ m)), rfl⟩)
    · by_contra h2
      obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ hG).isOpen_compl h2 1
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      exact h3 (hx1 m).2

/-- The set meets all sets of the filter. -/
def Pos (F : Set (Set X)) (S : Set X) : Prop := ∀ A ∈ F, (A ∩ S).Nonempty

omit [TopologicalSpace X] in
theorem Pos.mono {S T : Set X} (h : Pos F S) (hST : S ⊆ T) : Pos F T := fun A hA ↦
  (h A hA).mono (inter_subset_inter_right A hST)

theorem Pos.unb {S A : Set X} (hS : Pos F S) (hF : Big f F) (h : Layered f) (hA : A ∈ F) :
    Unb f (A ∩ S) := fun α ↦ by
  obtain ⟨x, ⟨h1, h2⟩, h3⟩ := hS _ (hF.inter _ hA _ (hF.tail h (succ α)))
  exact ⟨x, ⟨h1, h3⟩, (lt_succ α).trans_le h2⟩

theorem Big.pos (hF : Big f F) {A : Set X} (hA : A ∈ F) : Pos F A := fun _ hB ↦
  let ⟨x, hx, _⟩ := hF.unb _ (hF.inter _ hB _ hA) ⊥
  ⟨x, hx⟩

theorem Pos.exists_of_iUnion {S : ℕ → Set X} (hS : Pos F (⋃ n, S n)) (hF : Big f F)
    (h : Layered f) : ∃ n, Pos F (S n) := by
  by_contra! h1
  simp only [Pos, not_forall] at h1
  choose A hA hA' using h1
  obtain ⟨x, hx, hx'⟩ := hS _ (hF.iInter h hA)
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx'
  exact hA' n ⟨x, mem_iInter.1 hx n, hn⟩

/-- The points which are limits of points of the set with smaller values. -/
def lim (f : X → OmegaOne) (S : Set X) : Set X :=
  {x | ∀ O, IsOpen O → x ∈ O → ∃ y ∈ S, y ∈ O ∧ f y < f x}

theorem Pos.lim_mem {S : Set X} (hS : Pos F S) (hF : Big f F) (h : Layered f) : lim f S ∈ F := by
  refine hF.max _ (isClosed_iff_clusterPt.2 fun x hx O hO hxO ↦ ?_) fun G hG α ↦ ?_
  · obtain ⟨y, ⟨h1, h2⟩, h3⟩ := mem_closure_iff.1 (mem_closure_iff_clusterPt.2 hx)
      (O ∩ f ⁻¹' Iic (f x)) (hO.inter ((OmegaOne.isOpen_Iic _).preimage h.cont))
      ⟨hxO, le_refl (f x)⟩
    obtain ⟨z, h4, h5, h6⟩ := h3 O hO h1
    exact ⟨z, h4, h5, h6.trans_le h2⟩
  · obtain ⟨x, hx0, hx, hx1⟩ := exists_climb (f := f) (S := fun _ _ ↦ G ∩ S)
      (fun _ _ ↦ hS.unb hF h hG) h.nonempty α
    obtain ⟨y, hy, hy1, -⟩ := h.exists_cluster hx
    refine ⟨y, ⟨fun O hO hyO ↦ ?_, ?_⟩, hx0.trans (hy1 0)⟩
    · obtain ⟨n, hn, h3⟩ := hy O hO hyO 1
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      exact ⟨_, (hx1 m).2, h3, hy1 _⟩
    · by_contra h2
      obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ hG).isOpen_compl h2 1
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      exact h3 (hx1 m).1

/-- The initial parts of a set have countable dense subsets. -/
theorem Layered.exists_dense (h : Layered f) (S : Set X) (α : OmegaOne) :
    ∃ C ⊆ S, C.Countable ∧ ∀ z ∈ S, f z ≤ α → ∀ V, IsOpen V → z ∈ V → ∃ c ∈ C, c ∈ V := by
  obtain ⟨B, hB, -, hB'⟩ := h.base α
  have h1 : ∀ W : {W ∈ B | (W ∩ S).Nonempty}, ∃ x, x ∈ W.val ∩ S := fun W ↦ W.property.2
  choose c hc using h1
  have : Countable {W ∈ B | (W ∩ S).Nonempty} := (hB.mono (sep_subset _ _)).to_subtype
  refine ⟨range c, ?_, countable_range c, fun z hz hzα V hV hzV ↦ ?_⟩
  · rintro _ ⟨W, rfl⟩
    exact (hc W).2
  · obtain ⟨W, hW, hzW, hWV⟩ := hB' z hzα V hV hzV
    exact ⟨_, ⟨⟨W, hW, z, hzW, hz⟩, rfl⟩, hWV (hc ⟨W, hW, z, hzW, hz⟩).1⟩

/-- Most points lie in many of the given neighbourhoods. -/
theorem Pos.exists_good {D : Set X} (hD : Pos F D) (hF : Big f F) (h : Layered f)
    {v : X → Set X} (hv : ∀ x ∈ D, IsOpen (v x) ∧ x ∈ v x) :
    ∃ A ∈ F, ∀ z ∈ A, Pos F {x ∈ D | z ∈ v x} := by
  let S : Set X := {z | ¬ Pos F {x ∈ D | z ∈ v x}}
  by_cases hS : Pos F S
  · exfalso
    have h1 : ∀ z, ∃ A ∈ F, z ∈ S → A ∩ {x ∈ D | z ∈ v x} = ∅ := by
      intro z
      by_cases hz : z ∈ S
      · have h2 : ¬ Pos F {x ∈ D | z ∈ v x} := hz
        simp only [Pos, not_forall, not_nonempty_iff_eq_empty] at h2
        obtain ⟨A, hA, h3⟩ := h2
        exact ⟨A, hA, fun _ ↦ h3⟩
      · exact ⟨_, hF.univ, fun h ↦ (hz h).elim⟩
    choose A hA hA' using h1
    choose C hCS hC hC' using h.exists_dense S
    obtain ⟨x, ⟨h2, h3⟩, hxD⟩ := hD _ (hF.inter _
      (hF.diag h (A := fun β ↦ ⋂₀ (A '' C β)) fun β ↦ hF.sInter h ((hC β).image A) (by
        rintro _ ⟨z, -, rfl⟩
        exact hA z)) _ (hS.lim_mem hF h))
    obtain ⟨y, hyS, hyv, hyx⟩ := h3 _ (hv x hxD).1 (hv x hxD).2
    obtain ⟨c, hc, hcv⟩ := hC' (f y) y hyS le_rfl _ (hv x hxD).1 hyv
    exact notMem_empty x (hA' c (hCS _ hc) ▸ ⟨h2 _ hyx _ ⟨c, hc, rfl⟩, hxD, hcv⟩)
  · simp only [Pos, not_forall, not_nonempty_iff_eq_empty] at hS
    obtain ⟨A, hA, h1⟩ := hS
    refine ⟨A, hA, fun z hz ↦ ?_⟩
    by_contra h2
    exact notMem_empty z (h1 ▸ ⟨hz, h2⟩)

end TopologyByExample.OpenProblems.Resolved.ThreadPFA
