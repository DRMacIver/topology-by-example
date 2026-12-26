/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.OpenProblems.Resolved.LabelTower
import Mathlib.Tactic

/-!
# Tree covers from continua which overlap in the same way

Let `X` be a normal space in which any two subcontinua have a connected intersection. Let `F v` be
finitely many closed sets which cover `X`, and let `K v` be subcontinua such that `K u` meets `K v`
whenever `F u` meets `F v`. We construct a finite open cover of `X` whose nerve is a tree, such that
for each member `O` of the cover there is a `v` such that each point of `O` lies in a set `F u` for
which `K u` meets `K v`.

The members of the cover belong to sets `C` of indices for which the union of the `K v` with
`v ∈ C` is connected. By unicoherence, there is a `v ∈ C` such that `K v` meets all `K u` with
`u ∉ C` which meet the union. The sets which belong to the components of `C \ {v}` are the
successors of `C` in the tree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.TreeFamilies

open Labels

section Helly

variable {X : Type*} [TopologicalSpace X] [T2Space X]

theorem helly_three (hX : Unicoherent X) {A B C : Set X} (hA : IsCompact A) (hB : IsCompact B)
    (hC : IsCompact C) (hA' : IsConnected A) (hB' : IsConnected B) (hC' : IsConnected C)
    (hAB : (A ∩ B).Nonempty) (hAC : (A ∩ C).Nonempty) (hBC : (B ∩ C).Nonempty) :
    (A ∩ B ∩ C).Nonempty := by
  have h1 := hX (A ∪ B) C (hA.union hB) (IsConnected.union hAB hA' hB').isPreconnected hC
    hC'.isPreconnected
  obtain ⟨x, hx, hx'⟩ := isPreconnected_closed_iff.1 h1 A B hA.isClosed hB.isClosed
    inter_subset_left (hAC.imp fun x hx ↦ ⟨⟨.inl hx.1, hx.2⟩, hx.1⟩)
    (hBC.imp fun x hx ↦ ⟨⟨.inr hx.1, hx.2⟩, hx.1⟩)
  exact ⟨x, hx', hx.2⟩

/-- Pairwise intersecting subcontinua have a common point. -/
theorem helly (hX : Unicoherent X) {V : Type*} {K : V → Set X} (hK : ∀ v, IsCompact (K v))
    (hK' : ∀ v, IsConnected (K v)) (Q : Finset V) : ∀ M : Set X, IsCompact M → IsConnected M →
      (∀ u ∈ Q, (M ∩ K u).Nonempty) → (∀ u ∈ Q, ∀ v ∈ Q, (K u ∩ K v).Nonempty) →
      ∃ x ∈ M, ∀ u ∈ Q, x ∈ K u := by
  classical
  induction Q using Finset.induction_on with
  | empty =>
    intro M _ hM _ _
    obtain ⟨x, hx⟩ := hM.nonempty
    exact ⟨x, hx, by simp⟩
  | insert u Q _ ih =>
    intro M hMc hM hMK hKK
    have hu := hMK u (Finset.mem_insert_self u Q)
    obtain ⟨x, hx, hxQ⟩ := ih (M ∩ K u) (hMc.inter (hK u))
      ⟨hu, hX _ _ hMc hM.isPreconnected (hK u) (hK' u).isPreconnected⟩
      (fun w hw ↦ helly_three hX hMc (hK u) (hK w) hM (hK' u) (hK' w) hu
        (hMK w (Finset.mem_insert_of_mem hw))
        (hKK u (Finset.mem_insert_self u Q) w (Finset.mem_insert_of_mem hw)))
      fun v hv w hw ↦ hKK v (Finset.mem_insert_of_mem hv) w (Finset.mem_insert_of_mem hw)
    refine ⟨x, hx.1, fun w hw ↦ ?_⟩
    rcases Finset.mem_insert.1 hw with rfl | hw
    exacts [hx.2, hxQ w hw]

end Helly

variable {X : Type*} {V : Type}

/-- Two indices are close if their continua meet. -/
@[expose] public def Close (K : V → Set X) (u v : V) : Prop := (K u ∩ K v).Nonempty

theorem Close.symm {K : V → Set X} {u v : V} (h : Close K u v) : Close K v u := by
  rwa [Close, inter_comm]

variable [TopologicalSpace X]

/-- The set of indices `D` is a component of the set `C`. -/
structure IsComp (K : V → Set X) (C D : Set V) : Prop where
  sub : D ⊆ C
  conn : IsConnected (⋃ v ∈ D, K v)
  sep : ∀ u ∈ C, u ∉ D → ∀ v ∈ D, ¬ Close K u v

variable [Finite V] {K : V → Set X}

theorem exists_isComp (hK' : ∀ v, IsConnected (K v)) {C : Set V} {v : V} (hv : v ∈ C) :
    ∃ D, IsComp K C D ∧ v ∈ D := by
  have h1 : {D : Set V | v ∈ D ∧ D ⊆ C ∧ IsConnected (⋃ v ∈ D, K v)}.Finite := toFinite _
  obtain ⟨D, hvD, hD⟩ := h1.exists_le_maximal (a := {v})
    ⟨rfl, singleton_subset_iff.2 hv, by simpa using hK' v⟩
  refine ⟨D, ⟨hD.prop.2.1, hD.prop.2.2, fun u hu huD w hw huw ↦ huD ?_⟩, hvD rfl⟩
  refine hD.le_of_ge (y := insert u D) ⟨mem_insert_of_mem _ (hvD rfl),
    insert_subset hu hD.prop.2.1, ?_⟩ (subset_insert _ _) (mem_insert _ _)
  rw [biUnion_insert]
  obtain ⟨x, hx, hx'⟩ := huw
  exact IsConnected.union ⟨x, hx, mem_iUnion₂.2 ⟨w, hw, hx'⟩⟩ (hK' u) hD.prop.2.2

omit [Finite V] in
theorem IsComp.nonempty {C D : Set V} (h : IsComp K C D) : D.Nonempty := by
  obtain ⟨x, hx⟩ := h.conn.nonempty
  obtain ⟨v, hv, -⟩ := mem_iUnion₂.1 hx
  exact ⟨v, hv⟩

theorem IsComp.eq_of_mem (hK : ∀ v, IsClosed (K v)) (hK' : ∀ v, IsConnected (K v))
    {C D D' : Set V} (h : IsComp K C D) (h' : IsComp K C D') {v : V} (hv : v ∈ D) (hv' : v ∈ D') :
    D ⊆ D' := by
  intro u hu
  by_contra huD
  obtain ⟨x, -, hx, hx'⟩ := isPreconnected_closed_iff.1 h.conn.isPreconnected
    (⋃ v ∈ D ∩ D', K v) (⋃ v ∈ D \ D', K v)
    ((toFinite _).isClosed_biUnion fun v _ ↦ hK v) ((toFinite _).isClosed_biUnion fun v _ ↦ hK v)
    (by rw [← biUnion_union, inter_union_sdiff])
    (by
      obtain ⟨x, hx⟩ := (hK' v).nonempty
      exact ⟨x, mem_iUnion₂.2 ⟨v, hv, hx⟩, mem_iUnion₂.2 ⟨v, ⟨hv, hv'⟩, hx⟩⟩)
    (by
      obtain ⟨x, hx⟩ := (hK' u).nonempty
      exact ⟨x, mem_iUnion₂.2 ⟨u, hu, hx⟩, mem_iUnion₂.2 ⟨u, ⟨hu, huD⟩, hx⟩⟩)
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 hx
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx'
  exact h'.sep b (h.sub hb.1) hb.2 a ha.2 ⟨x, hxb, hxa⟩

/-- Finitely many disjoint closed sets have disjoint neighbourhoods. -/
theorem exists_disjoint_nhds [NormalSpace X] {ι : Type*} [Finite ι] {F : ι → Set X}
    (hF : ∀ i, IsClosed (F i)) (hd : ∀ i j, i ≠ j → Disjoint (F i) (F j)) :
    ∃ H : ι → Set X, (∀ i, IsOpen (H i)) ∧ (∀ i, F i ⊆ H i) ∧
      ∀ i j, i ≠ j → Disjoint (H i) (H j) := by
  have h1 : ∀ i, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ F i ⊆ A ∧ (∀ j, j ≠ i → F j ⊆ B) ∧
      Disjoint A B := fun i ↦ by
    obtain ⟨A, B, hA, hB, h1, h2, h3⟩ := normal_separation (hF i)
      ((toFinite {j | j ≠ i}).isClosed_biUnion fun j _ ↦ hF j)
      (disjoint_iUnion₂_right.2 fun j hj ↦ hd i j (Ne.symm hj))
    exact ⟨A, B, hA, hB, h1, fun j hj ↦
      (subset_biUnion_of_mem (u := F) (show j ∈ {j | j ≠ i} from hj)).trans h2, h3⟩
  choose A B hA hB h1 h2 h3 using h1
  refine ⟨fun i ↦ A i ∩ ⋂ j ∈ {j | j ≠ i}, B j, fun i ↦ (hA i).inter
    ((toFinite _).isOpen_biInter fun j _ ↦ hB j), fun i ↦ subset_inter (h1 i)
      (subset_iInter₂ fun j hj ↦ h2 j i (Ne.symm hj)), fun i j hij ↦ ?_⟩
  exact disjoint_left.2 fun x hx hx' ↦ disjoint_left.1 (h3 i) hx.1
    (mem_iInter₂.1 hx'.2 i hij)

/-- A finite family of open sets, ordered as a rooted tree, such that only successive sets meet.
All sets except for the root lie in the closed set `R`. -/
structure Family (F K : V → Set X) (A G R : Set X) (T : Type) (O : T → Set X) (par : T → Option T)
    (rk : T → ℕ) : Prop where
  isOpen : ∀ t, IsOpen (O t)
  sub : ∀ t, O t ⊆ G
  small : ∀ t, ∃ v, ∀ x ∈ O t, ∃ u, x ∈ F u ∧ Close K u v
  closed : IsClosed R
  nhds : A ⊆ interior R
  cover : R ⊆ ⋃ t, O t
  inner : ∀ t, par t ≠ none → O t ⊆ R
  nerve : ∀ s t, s ≠ t → (O s ∩ O t).Nonempty → par s = some t ∨ par t = some s
  rank : ∀ s t, par s = some t → rk t < rk s

/-- The construction of the tree. -/
theorem exists_family [T2Space X] [NormalSpace X] (hX : Unicoherent X) (hK : ∀ v, IsCompact (K v))
    (hK' : ∀ v, IsConnected (K v)) {F : V → Set X} (hF : ∀ v, IsClosed (F v))
    (hFc : ∀ x, ∃ v, x ∈ F v) (hFK : ∀ u v, (F u ∩ F v).Nonempty → Close K u v) (C : Set V) :
    IsConnected (⋃ v ∈ C, K v) →
    (∀ u ∉ C, ∀ v ∉ C, (∃ w ∈ C, Close K u w) → (∃ w ∈ C, Close K v w) → Close K u v) →
    ∀ G : Set X, IsOpen G → (⋃ v ∈ C, F v) ⊆ G →
      ∃ (R : Set X) (T : Type) (_ : Finite T) (O : T → Set X) (par : T → Option T) (rk : T → ℕ),
        Family F K (⋃ v ∈ C, F v) G R T O par rk := by
  classical
  induction C using WellFoundedLT.induction with
  | ind C ih =>
  intro hC hQ G hG hFG
  -- an index in `C` which is close to all neighbours of `C`
  obtain ⟨v, hvC, hv⟩ : ∃ v ∈ C, ∀ u ∉ C, (∃ w ∈ C, Close K u w) → Close K u v := by
    let Q : Finset V := (toFinite {u | u ∉ C ∧ ∃ w ∈ C, Close K u w}).toFinset
    have hQm : ∀ u, u ∈ Q ↔ u ∉ C ∧ ∃ w ∈ C, Close K u w := fun u ↦ by simp [Q]
    obtain ⟨x, hx, hxQ⟩ := helly hX hK hK' Q (⋃ v ∈ C, K v)
      ((toFinite C).isCompact_biUnion fun v _ ↦ hK v) hC (fun u hu ↦ by
        obtain ⟨-, w, hw, x, hxu, hxw⟩ := (hQm u).1 hu
        exact ⟨x, mem_iUnion₂.2 ⟨w, hw, hxw⟩, hxu⟩)
      fun u hu w hw ↦ hQ u ((hQm u).1 hu).1 w ((hQm w).1 hw).1 ((hQm u).1 hu).2 ((hQm w).1 hw).2
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.1 hx
    exact ⟨v, hv, fun u hu hu' ↦ ⟨x, hxQ u ((hQm u).2 ⟨hu, hu'⟩), hxv⟩⟩
  let ι := {D : Set V // IsComp K (C \ {v}) D}
  have hdisj : ∀ D D' : ι, D ≠ D' → Disjoint (⋃ v ∈ D.val, F v) (⋃ v ∈ D'.val, F v) := by
    intro D D' hne
    refine disjoint_left.2 fun x hx hx' ↦ hne ?_
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 hx
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx'
    have h1 : a ∈ D'.val := by
      by_contra h1
      exact D'.property.sep a (D.property.sub ha) h1 b hb (hFK a b ⟨x, hxa, hxb⟩)
    have hKc := fun v ↦ (hK v).isClosed
    exact Subtype.ext ((D.property.eq_of_mem hKc hK' D'.property ha h1).antisymm
      (D'.property.eq_of_mem hKc hK' D.property h1 ha))
  have hFcl : ∀ D : Set V, IsClosed (⋃ v ∈ D, F v) := fun D ↦
    (toFinite D).isClosed_biUnion fun v _ ↦ hF v
  -- a neighbourhood which meets only the sets which are close to `C`
  let G₀ : Set X := G ∩ ⋂ u ∈ {u | u ∉ C ∧ ¬ ∃ w ∈ C, Close K u w}, (F u)ᶜ
  have hG₀ : IsOpen G₀ := hG.inter ((toFinite _).isOpen_biInter fun u _ ↦ (hF u).isOpen_compl)
  have hFG₀ : (⋃ v ∈ C, F v) ⊆ G₀ := subset_inter hFG (subset_iInter₂ fun u hu x hx hxu ↦ by
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.1 hx
    exact hu.2 ⟨w, hw, hFK u w ⟨x, hxu, hxw⟩⟩)
  obtain ⟨H, hHo, hFH, hHd⟩ := exists_disjoint_nhds (fun D : ι ↦ hFcl D.val) hdisj
  have hsub : ∀ D : ι, D.val ⊆ C := fun D ↦ D.property.sub.trans sdiff_subset
  have hG₁ : ∀ D : ι, ∃ G₁ : Set X, IsOpen G₁ ∧ (⋃ v ∈ D.val, F v) ⊆ G₁ ∧
      closure G₁ ⊆ G₀ ∩ H D := fun D ↦
    normal_exists_closure_subset (hFcl D.val) (hG₀.inter (hHo D))
      (subset_inter ((biUnion_subset_biUnion_left (hsub D)).trans hFG₀) (hFH D))
  choose G₁ hG₁o hFG₁ hG₁c using hG₁
  have hIH : ∀ D : ι, ∃ (R : Set X) (T : Type) (_ : Finite T) (O : T → Set X)
      (par : T → Option T) (rk : T → ℕ), Family F K (⋃ v ∈ D.val, F v) (G₁ D) R T O par rk := by
    intro D
    have hout : ∀ u ∉ D.val, (∃ w ∈ D.val, Close K u w) → u = v ∨ u ∉ C := fun u hu ⟨w, hw, huw⟩ ↦
      by_contra fun h ↦ by
        push Not at h
        exact D.property.sep u ⟨h.2, h.1⟩ hu w hw huw
    have hup : ∀ u, (∃ w ∈ D.val, Close K u w) → ∃ w ∈ C, Close K u w := fun u ⟨w, hw, huw⟩ ↦
      ⟨w, hsub D hw, huw⟩
    refine ih D.val (lt_of_le_of_ne (hsub D) fun h ↦ ?_) D.property.conn
      (fun u hu w hw hu' hw' ↦ ?_) (G₁ D) (hG₁o D) (hFG₁ D)
    · rw [← h] at hvC
      exact (D.property.sub hvC).2 rfl
    · rcases hout u hu hu' with h1 | h1 <;> rcases hout w hw hw' with h2 | h2
      · obtain ⟨x, hx⟩ := (hK' v).nonempty
        rw [h1, h2]
        exact ⟨x, hx, hx⟩
      · rw [h1]
        exact (hv w h2 (hup w hw')).symm
      · rw [h2]
        exact hv u h1 (hup u hu')
      · exact hQ u h1 w h2 (hup u hu') (hup w hw')
  choose R T hT O par rk hfam using hIH
  obtain ⟨G', hG'o, hG', hG'c⟩ := normal_exists_closure_subset
    ((hFcl C).union (isClosed_iUnion_of_finite fun D : ι ↦ isClosed_closure (s := G₁ D))) hG₀
    (union_subset hFG₀ (iUnion_subset fun D ↦ (hG₁c D).trans inter_subset_left))
  let par' : Option (Σ D, T D) → Option (Option (Σ D, T D))
    | none => none
    | some ⟨D, t⟩ => some ((par D t).map fun s ↦ ⟨D, s⟩)
  let O' : Option (Σ D, T D) → Set X
    | none => G₀ \ ⋃ D, R D
    | some ⟨D, t⟩ => O D t
  let rk' : Option (Σ D, T D) → ℕ
    | none => 0
    | some ⟨D, t⟩ => rk D t + 1
  have hO₁ : ∀ D t, O D t ⊆ G₁ D := fun D t ↦ (hfam D).sub t
  have hroot : ∀ D t, (O' none ∩ O D t).Nonempty → par D t = none := by
    rintro D t ⟨x, hx, hx'⟩
    by_contra h
    exact hx.2 (mem_iUnion.2 ⟨D, (hfam D).inner t h hx'⟩)
  have hFin : Finite (Option (Σ D, T D)) := inferInstance
  refine ⟨closure G', Option (Σ D, T D), hFin, O', par', rk', ?_, ?_, ?_, isClosed_closure, ?_, ?_,
    ?_, ?_, ?_⟩
  · rintro (_ | ⟨D, t⟩)
    · exact hG₀.sdiff (isClosed_iUnion_of_finite fun D ↦ (hfam D).closed)
    · exact (hfam D).isOpen t
  · rintro (_ | ⟨D, t⟩)
    · exact sdiff_subset.trans inter_subset_left
    · exact ((hO₁ D t).trans subset_closure).trans
        ((hG₁c D).trans (inter_subset_left.trans inter_subset_left))
  · rintro (_ | ⟨D, t⟩)
    · refine ⟨v, fun x hx ↦ ?_⟩
      obtain ⟨u, hu⟩ := hFc x
      refine ⟨u, hu, ?_⟩
      by_cases huC : u ∈ C
      · by_cases huv : u = v
        · rw [huv]
          obtain ⟨y, hy⟩ := (hK' v).nonempty
          exact ⟨y, hy, hy⟩
        · obtain ⟨D, hD, huD⟩ := exists_isComp hK' (C := C \ {v}) (v := u) ⟨huC, huv⟩
          exact (hx.2 (mem_iUnion.2 ⟨⟨D, hD⟩, interior_subset
            ((hfam ⟨D, hD⟩).nhds (mem_iUnion₂.2 ⟨u, huD, hu⟩))⟩)).elim
      · refine hv u huC (by_contra fun h ↦ ?_)
        exact mem_iInter₂.1 hx.1.2 u ⟨huC, h⟩ hu
    · exact (hfam D).small t
  · exact (subset_union_left.trans hG').trans (interior_maximal subset_closure hG'o)
  · intro x hx
    by_cases h : x ∈ ⋃ D, R D
    · obtain ⟨D, hD⟩ := mem_iUnion.1 h
      obtain ⟨t, ht⟩ := mem_iUnion.1 ((hfam D).cover hD)
      exact mem_iUnion.2 ⟨some ⟨D, t⟩, ht⟩
    · exact mem_iUnion.2 ⟨none, hG'c hx, h⟩
  · rintro (_ | ⟨D, t⟩) ht
    · exact (ht rfl).elim
    · exact (hO₁ D t).trans (subset_closure.trans (((subset_iUnion (fun D ↦ closure (G₁ D)) D).trans
        (subset_union_right.trans hG')).trans subset_closure))
  · rintro (_ | ⟨D, s⟩) (_ | ⟨D', t⟩) hne hst
    · exact (hne rfl).elim
    · right
      change some ((par D' t).map _) = _
      rw [hroot D' t hst]
      rfl
    · left
      change some ((par D s).map _) = _
      rw [hroot D s (by rwa [inter_comm])]
      rfl
    · obtain ⟨x, hx, hx'⟩ := hst
      have hDD : D = D' := by
        by_contra h
        exact disjoint_left.1 (hHd D D' h) (hG₁c D (subset_closure (hO₁ D s hx))).2
          (hG₁c D' (subset_closure (hO₁ D' t hx'))).2
      subst hDD
      have hne' : s ≠ t := fun h ↦ hne (by rw [h])
      refine ((hfam D).nerve s t hne' ⟨x, hx, hx'⟩).imp (fun h ↦ ?_) fun h ↦ ?_
      · change some ((par D s).map _) = _
        rw [h]
        rfl
      · change some ((par D t).map _) = _
        rw [h]
        rfl
  · rintro (_ | ⟨D, s⟩) t h
    · exact (Option.some_ne_none _ h.symm).elim
    · have h1 : (par D s).map (fun s ↦ (⟨D, s⟩ : Σ D, T D)) = t := Option.some.inj h
      subst h1
      cases h2 : par D s with
      | none => exact Nat.succ_pos _
      | some u => exact Nat.succ_lt_succ ((hfam D).rank s u h2)

/-- A family of sets of which only successive members of a rooted tree meet is a tree cover. -/
theorem isTreeCover_nerve [ConnectedSpace X] {ι T : Type} [Finite ι] {O : ι → Set X}
    (hO : ∀ i, IsOpen (O i)) (hne : ∀ i, (O i).Nonempty) (hcov : ⋃ i, O i = univ) {e : ι → T}
    (he : Injective e) {par : ι → Option T} {rk : T → ℕ}
    (hnerve : ∀ s t, s ≠ t → (O s ∩ O t).Nonempty → par s = some (e t) ∨ par t = some (e s))
    (hrank : ∀ s t, par s = some (e t) → rk (e t) < rk (e s)) :
    TreeLike.IsTreeCover (TreeLike.nerveGraph O) O := by
  classical
  have := Fintype.ofFinite ι
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  obtain ⟨i₀, -⟩ := mem_iUnion.1 (hcov.ge (mem_univ x₀))
  have : Nonempty ι := ⟨i₀⟩
  have hconn : (TreeLike.nerveGraph O).Connected := by
    refine SimpleGraph.Connected.mk fun i j ↦ ?_
    let A := ⋃ k ∈ {k | (TreeLike.nerveGraph O).Reachable i k}, O k
    let B := ⋃ k ∈ {k | ¬ (TreeLike.nerveGraph O).Reachable i k}, O k
    by_contra hij
    obtain ⟨x, -, hxA, hxB⟩ := isPreconnected_univ (α := X) A B
      (isOpen_biUnion fun k _ ↦ hO k) (isOpen_biUnion fun k _ ↦ hO k) (fun x _ ↦ by
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov.ge (mem_univ x))
        by_cases h : (TreeLike.nerveGraph O).Reachable i k
        exacts [.inl (mem_iUnion₂.2 ⟨k, h, hk⟩), .inr (mem_iUnion₂.2 ⟨k, h, hk⟩)])
      (by
        obtain ⟨x, hx⟩ := hne i
        exact ⟨x, mem_univ x, mem_iUnion₂.2 ⟨i, .refl i, hx⟩⟩)
      (by
        obtain ⟨x, hx⟩ := hne j
        exact ⟨x, mem_univ x, mem_iUnion₂.2 ⟨j, hij, hx⟩⟩)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 hxA
    obtain ⟨l, hl, hxl⟩ := mem_iUnion₂.1 hxB
    have hkl : k ≠ l := fun h ↦ hl (h ▸ hk)
    exact hl (SimpleGraph.Reachable.trans hk
      (SimpleGraph.Adj.reachable (show (TreeLike.nerveGraph O).Adj k l from ⟨hkl, x, hxk, hxl⟩)))
  refine ⟨?_, hO, hne, hcov, fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩,
    fun a b c hab hbc hac ↦ ?_⟩
  · rw [SimpleGraph.isTree_iff_connected_and_card]
    refine ⟨hconn, le_antisymm ?_ hconn.card_vert_le_card_edgeSet_add_one⟩
    obtain ⟨r, -, hr⟩ := Finset.exists_min_image Finset.univ (fun i ↦ rk (e i))
      ⟨i₀, Finset.mem_univ i₀⟩
    let g : ι → Sym2 ι := fun i ↦ if h : ∃ j, par i = some (e j) then s(i, h.choose) else s(i, i)
    have hg : ∀ i j, par i = some (e j) → g i = s(i, j) := fun i j hij ↦ by
      have h : ∃ j, par i = some (e j) := ⟨j, hij⟩
      have h1 : h.choose = j := he (Option.some.inj (h.choose_spec.symm.trans hij))
      rw [show g i = s(i, h.choose) from dite_eq_left h, h1]
    have hsub : (TreeLike.nerveGraph O).edgeSet ⊆ g '' {i | i ≠ r} := by
      intro x hx
      induction x using Sym2.ind with
      | h i j =>
        obtain ⟨hij, hm⟩ : i ≠ j ∧ (O i ∩ O j).Nonempty := hx
        have hroot : ∀ i j, par i = some (e j) → i ≠ r := fun i j h h' ↦
          absurd (hr j (Finset.mem_univ j)) (not_le.2 (h' ▸ hrank i j h))
        rcases hnerve i j hij hm with h | h
        · exact ⟨i, hroot i j h, hg i j h⟩
        · exact ⟨j, hroot j i h, (hg j i h).trans Sym2.eq_swap⟩
    have h1 : (TreeLike.nerveGraph O).edgeSet.ncard ≤ {i | i ≠ r}.ncard :=
      (ncard_le_ncard hsub (toFinite _)).trans (ncard_image_le (toFinite _))
    have h2 : {i | i ≠ r}.ncard + 1 = Nat.card ι := by
      rw [← ncard_univ, ← ncard_sdiff_singleton_add_one (mem_univ r) (toFinite _)]
      congr 2
      ext
      simp
    rw [Nat.card_coe_set_eq]
    omega
  · by_contra hcon
    obtain ⟨x, ⟨ha, hb⟩, hc⟩ := ne_empty_iff_nonempty.1 hcon
    have h1 := hnerve a b hab ⟨x, ha, hb⟩
    have h2 := hnerve b c hbc ⟨x, hb, hc⟩
    have h3 := hnerve a c hac ⟨x, ha, hc⟩
    have key : ∀ {i j k : ι}, par i = some (e j) → par i = some (e k) → j = k := fun h h' ↦
      he (Option.some.inj (h.symm.trans h'))
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3
    · exact hbc (key h1 h3)
    · have := hrank _ _ h1
      have := hrank _ _ h2
      have := hrank _ _ h3
      omega
    · exact hbc (key h1 h3)
    · exact hab (key h3 h2)
    · exact hac (key h1 h2)
    · exact hac (key h1 h2)
    · have := hrank _ _ h1
      have := hrank _ _ h2
      have := hrank _ _ h3
      omega
    · exact hab (key h3 h2)

/-- A tree cover from continua which overlap in the same way as the sets of a closed cover. -/
public theorem exists_treeCover [T2Space X] [NormalSpace X] [ConnectedSpace X]
    (hX : Unicoherent X) (hK : ∀ v, IsCompact (K v)) (hK' : ∀ v, IsConnected (K v))
    {F : V → Set X} (hF : ∀ v, IsClosed (F v)) (hFn : ∀ v, (F v).Nonempty)
    (hFc : ∀ x, ∃ v, x ∈ F v) (hFK : ∀ u v, (F u ∩ F v).Nonempty → Close K u v) :
    ∃ (ι : Type) (_ : Fintype ι) (G : SimpleGraph ι) (O : ι → Set X), TreeLike.IsTreeCover G O ∧
      ∀ i, ∃ v, ∀ x ∈ O i, ∃ u, x ∈ F u ∧ Close K u v := by
  classical
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  obtain ⟨v₀, hv₀⟩ := hFc x₀
  obtain ⟨D, hD, hvD⟩ := exists_isComp hK' (mem_univ v₀)
  have hDu : D = univ := by
    by_contra hne
    obtain ⟨u, hu⟩ := (ne_univ_iff_exists_notMem D).1 hne
    obtain ⟨x, -, hx, hx'⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := X))
      (⋃ v ∈ D, F v) (⋃ v ∈ Dᶜ, F v) ((toFinite _).isClosed_biUnion fun v _ ↦ hF v)
      ((toFinite _).isClosed_biUnion fun v _ ↦ hF v) (fun x _ ↦ by
        obtain ⟨v, hv⟩ := hFc x
        by_cases h : v ∈ D
        exacts [.inl (mem_iUnion₂.2 ⟨v, h, hv⟩), .inr (mem_iUnion₂.2 ⟨v, h, hv⟩)])
      ⟨x₀, mem_univ _, mem_iUnion₂.2 ⟨v₀, hvD, hv₀⟩⟩
      (by
        obtain ⟨x, hx⟩ := hFn u
        exact ⟨x, mem_univ _, mem_iUnion₂.2 ⟨u, hu, hx⟩⟩)
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 hx
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx'
    exact hD.sep b (mem_univ b) hb a ha (hFK b a ⟨x, hxb, hxa⟩)
  have hconn := hD.conn
  rw [hDu] at hconn
  obtain ⟨R, T, _, O, par, rk, h⟩ := exists_family hX hK hK' hF hFc hFK univ hconn
    (fun u hu ↦ (hu (mem_univ u)).elim) univ isOpen_univ (subset_univ _)
  have := Fintype.ofFinite {t // (O t).Nonempty}
  refine ⟨{t // (O t).Nonempty}, inferInstance, _, fun t ↦ O t.val,
    isTreeCover_nerve (e := Subtype.val) (par := fun t ↦ par t.val) (rk := rk)
      (fun t ↦ h.isOpen t) (fun t ↦ t.property) ?_ Subtype.val_injective
      (fun s t hst ↦ h.nerve _ _ fun h ↦ hst (Subtype.ext h)) (fun s t ↦ h.rank _ _),
    fun t ↦ h.small t⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨v, hv⟩ := hFc x
  obtain ⟨t, ht⟩ := mem_iUnion.1 (h.cover (interior_subset (h.nhds
    (mem_iUnion₂.2 ⟨v, mem_univ v, hv⟩))))
  exact mem_iUnion.2 ⟨⟨t, x, ht⟩, ht⟩

end TopologyByExample.OpenProblems.Resolved.TreeFamilies
