/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.OrderExtra

/-!
# Well orders on countable compact Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OrdinalTopologySpace

universe u

variable {X : Type u} [τ : TopologicalSpace X]

private theorem of_cuts [CompactSpace X] {Y : Type*} [LinearOrder Y] [WellFoundedLT Y]
    (f : X → Y) (hf : Function.Injective f)
    (ho : ∀ x, IsOpen {y | f y < f x} ∧ IsOpen {y | f x < f y}) :
    OrdinalTopologySpace X := by
  let o := LinearOrder.lift' f hf
  let : LinearOrder X := o
  let t := Preorder.topology X
  have ht : @OrderTopology X t o.toPreorder := ⟨rfl⟩
  have hc : @Continuous X X τ t id := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨x, rfl | rfl⟩
    · exact (ho x).2
    · exact (ho x).1
  have hh : @T2Space X t := by
    let := t
    infer_instance
  let hb := @Continuous.homeoOfEquivCompactToT2 X X τ t _ hh (Equiv.refl X) hc
  have he : τ = t := by
    have h : @Continuous X X t τ id := @Homeomorph.continuous_invFun X X τ t hb
    exact le_antisymm (continuous_id_iff_le.mp hc) (continuous_id_iff_le.mp h)
  clear ht hh hb hc
  unfold t at he
  clear t
  exact ⟨o, InvImage.wf f wellFounded_lt, ⟨he⟩⟩

private theorem rank {U : Set X} (hu : IsOpen U) (h : OrdinalTopologySpace U) :
    ∃ f : X → Ordinal.{u}, U.InjOn f ∧ ∀ x ∈ U,
      IsOpen {y ∈ U | f y < f x} ∧ IsOpen {y ∈ U | f x < f y} := by
  classical
  obtain ⟨o, hw, ht⟩ := h.out
  have : IsWellOrder U (· < ·) := { wf := hw }
  let r (x : U) := Ordinal.typein (· < ·) x
  let f (x : X) := if h : x ∈ U then r ⟨x,h⟩ else 0
  have he (x : U) : f x = r x := by simp [f, x.property]
  refine ⟨f, fun x hx y hy e ↦ ?_, fun x hx ↦ ?_⟩
  · exact congrArg Subtype.val (Ordinal.typein_injective (α := U) (· < ·)
      ((he ⟨x,hx⟩).symm.trans (e.trans (he ⟨y,hy⟩))))
  · have left : {y ∈ U | f y < f x} = Subtype.val '' Iio (⟨x,hx⟩ : U) := by
      ext y
      by_cases hy : y ∈ U
      · simp [f, r, hx, hy]
      · simp [hy]
    have right : {y ∈ U | f x < f y} = Subtype.val '' Ioi (⟨x,hx⟩ : U) := by
      ext y
      by_cases hy : y ∈ U
      · simp [f, r, hx, hy]
      · simp [hy]
    rw [left, right]
    exact ⟨hu.isOpenMap_subtypeVal _ isOpen_Iio, hu.isOpenMap_subtypeVal _ isOpen_Ioi⟩

private def good (x : X) := ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ OrdinalTopologySpace U

private theorem patch [CompactSpace X] [T2Space X] [Countable X] [ZeroDimensionalSpace X]
    {K : Set X} (hk : IsClopen K) {p : X} (_hp : p ∈ K)
    (h : ∀ x ∈ K, x ≠ p → good x) : OrdinalTopologySpace K := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isClosed.isCompact
  have : Nonempty X := ⟨p⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have piece (n : ℕ) : ∃ (T : Set X) (r : X → Ordinal.{u}), IsClopen T ∧ p ∉ T ∧
      (e n ∈ K → e n ≠ p → e n ∈ T) ∧ T.InjOn r ∧ ∀ x ∈ T,
      IsOpen {y ∈ T | r y < r x} ∧ IsOpen {y ∈ T | r x < r y} := by
    by_cases hn : e n ∈ K ∧ e n ≠ p
    · obtain ⟨U, hu, hx, ho⟩ := h _ hn.1 hn.2
      obtain ⟨T, ht, hxt, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
        (show e n ∈ U \ {p} from ⟨hx, hn.2⟩) (hu.isOpen.sdiff isClosed_singleton)
      obtain ⟨r, hi, hc⟩ := rank hu.isOpen ho
      have ht' : IsClopen T := ht
      have hsub : T ⊆ U := hs.trans sdiff_subset
      refine ⟨T, r, ht', fun h ↦ (hs h).2 rfl, fun _ _ ↦ hxt, hi.mono hsub, fun x hx ↦ ?_⟩
      obtain ⟨hl, hr⟩ := hc _ (hsub hx)
      have eq (P : X → Prop) : {y ∈ T | P y} = T ∩ {y ∈ U | P y} :=
        Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, hsub h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩
      rw [eq, eq]
      exact ⟨ht'.isOpen.inter hl, ht'.isOpen.inter hr⟩
    · exact ⟨∅, fun _ ↦ 0, isClopen_empty, notMem_empty _, fun h h' ↦ (hn ⟨h,h'⟩).elim,
        injOn_empty _, fun _ h ↦ h.elim⟩
  choose T r ht _hpt het hi hc using piece
  let S (n : ℕ) := T n \ ⋃ i ∈ Iio n, T i
  have hs (n : ℕ) : IsClopen (S n) :=
    (ht n).inter ((finite_Iio n).isClopen_biUnion fun i _ ↦ ht i).compl
  have unique {x : X} {i j : ℕ} (hi : x ∈ S i) (hj : x ∈ S j) : i = j :=
    le_antisymm (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
      (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  have cover (x : X) (hx : x ∈ K) (hxp : x ≠ p) : ∃ n, x ∈ S n := by
    have hex : ∃ n, x ∈ T n := by
      obtain ⟨n, rfl⟩ := he x
      exact ⟨n, het n hx hxp⟩
    refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
    intro h
    obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp h
    exact Nat.find_min hex hk h'
  let key (x : X) : WithTop ℕ ×ₗ Ordinal.{u} :=
    if h : ∃ i, x ∈ S i then toLex (↑h.choose, r h.choose x) else toLex (⊤, 0)
  have val {x : X} {i : ℕ} (hx : x ∈ S i) : key x = toLex (↑i, r i x) := by
    have hex : ∃ n, x ∈ S n := ⟨i, hx⟩
    simp only [key, dite_eq_left hex, unique hex.choose_spec hx]
  have top {x : X} (hx : ¬∃ n, x ∈ S n) : key x = toLex (⊤,0) := by simp [key, hx]
  apply of_cuts (fun x : K ↦ key x.val)
  · intro x y hxy
    change key x.val = key y.val at hxy
    apply Subtype.ext
    by_cases hx : ∃ i, x.val ∈ S i
    · obtain ⟨i, hi'⟩ := hx
      rw [val hi'] at hxy
      by_cases hy : ∃ j, y.val ∈ S j
      · obtain ⟨j, hj⟩ := hy
        rw [val hj] at hxy
        simp only [EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq, Nat.cast_inj] at hxy
        obtain ⟨rfl, e⟩ := hxy
        exact hi _ hi'.1 hj.1 e
      rw [top hy] at hxy
      simp at hxy
    have hx' := not_not.mp (mt (cover _ x.property) hx)
    refine hx'.trans (not_not.mp (mt (cover _ y.property) ?_)).symm
    rintro ⟨i, hi⟩
    rw [top hx, val hi] at hxy
    simp at hxy
  · intro x
    suffices IsOpen {y | key y < key x.val} ∧ IsOpen {y | key x.val < key y} from
      ⟨this.1.preimage continuous_subtypeVal, this.2.preimage continuous_subtypeVal⟩
    by_cases hx : ∃ i, x.val ∈ S i
    · obtain ⟨i, hxi⟩ := hx
      obtain ⟨hl, hr⟩ := hc _ _ hxi.1
      have left : {y | key y < key x.val} =
          (⋃ j ∈ Iio i, S j) ∪ (S i ∩ {y ∈ T i | r i y < r i x.val}) := by
        ext y
        rw [mem_ofPred, val hxi, mem_union, mem_iUnion₂]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hy⟩ := hy
          rw [val hy, Prod.Lex.toLex_lt_toLex]
          refine (or_congr WithTop.coe_lt_coe (and_congr WithTop.coe_eq_coe Iff.rfl)).trans ?_
          simp only [mem_Iio, mem_inter_iff, mem_ofPred]
          constructor
          · rintro (hj | ⟨rfl, he⟩)
            · exact Or.inl ⟨j, hj, hy⟩
            · exact Or.inr ⟨hy, hy.1, he⟩
          · rintro (⟨k, hk, hyk⟩ | ⟨hi, -, hh⟩)
            · exact Or.inl (unique hyk hy ▸ hk)
            · obtain rfl := unique hi hy
              exact Or.inr ⟨rfl, hh⟩
        · rw [top hy]
          simp [Prod.Lex.toLex_lt_toLex, show ∀ j, y ∉ S j from not_exists.mp hy]
      have right : {y | key x.val < key y} =
          (⋃ j ∈ Iic i, S j)ᶜ ∪ (S i ∩ {y ∈ T i | r i x.val < r i y}) := by
        ext y
        rw [mem_ofPred, val hxi, mem_union, mem_compl_iff, mem_iUnion₂]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hy⟩ := hy
          rw [val hy, Prod.Lex.toLex_lt_toLex]
          refine (or_congr WithTop.coe_lt_coe (and_congr WithTop.coe_eq_coe Iff.rfl)).trans ?_
          simp only [mem_Iic, mem_inter_iff, mem_ofPred]
          constructor
          · rintro (hj | ⟨rfl, he⟩)
            · refine Or.inl ?_
              rintro ⟨k, hk, hyk⟩
              exact hj.not_ge (unique hyk hy ▸ hk)
            · exact Or.inr ⟨hy, hy.1, he⟩
          · rintro (h | ⟨hi, -, hh⟩)
            · exact Or.inl (lt_of_not_ge fun h' ↦ h ⟨j,h',hy⟩)
            · obtain rfl := unique hi hy
              exact Or.inr ⟨rfl, hh⟩
        · rw [top hy]
          simp [Prod.Lex.toLex_lt_toLex, show ∀ j, y ∉ S j from not_exists.mp hy]
      rw [left, right]
      exact ⟨(isOpen_biUnion fun j _ ↦ (hs j).isOpen).union ((hs i).isOpen.inter hl),
        ((finite_Iic i).isClosed_biUnion fun j _ ↦ (hs j).isClosed).isOpen_compl.union
          ((hs i).isOpen.inter hr)⟩
    · have left : {y | key y < key x.val} = ⋃ i, S i := by
        ext y
        rw [mem_ofPred, top hx, mem_iUnion]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hj⟩ := hy
          rw [val hj]
          exact iff_of_true (Prod.Lex.toLex_lt_toLex.mpr (Or.inl (WithTop.coe_lt_top _)))
            ⟨j, hj⟩
        · simp [top hy, hy]
      have right : {y | key x.val < key y} = ∅ := by
        apply eq_empty_of_forall_notMem
        intro y
        rw [mem_ofPred, top hx]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hj⟩ := hy
          simp [val hj, Prod.Lex.toLex_lt_toLex]
        · simp [top hy]
      rw [left, right]
      exact ⟨isOpen_iUnion fun i ↦ (hs i).isOpen, isOpen_empty⟩

/-- Every countable compact Hausdorff space admits a compatible well order. -/
theorem countableCompact [CompactSpace X] [T2Space X] [Countable X] :
    OrdinalTopologySpace X := by
  classical
  rcases isEmpty_or_nonempty X with he | ⟨x⟩
  · exact of_cuts (fun _ ↦ (0 : ℕ)) (fun x ↦ isEmptyElim x) (fun x ↦ isEmptyElim x)
  have : ScatteredSpace X := CompactHausdorff.compact_t2_countable_scattered
  have : TotallyDisconnectedSpace X := inferInstance
  have : ZeroDimensionalSpace X := inferInstance
  have hall : ∀ y : X, good y := by
    by_contra! h
    obtain ⟨y, hy⟩ := h
    obtain ⟨p, hp, U, hu, hs⟩ :=
      ScatteredSpace.exists_isolated (s := {y | ¬good y}) ⟨y,hy⟩
    obtain ⟨K, hk, hpk, hku⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp hu
    exact hp ⟨K, hk, hpk, patch hk hpk fun z hz hzp ↦
      Classical.byContradiction fun he ↦ hzp (hs ⟨hku hz, he⟩)⟩
  exact (Homeomorph.ordinalTopology_iff (Homeomorph.Set.univ X)).mp
    (patch isClopen_univ (mem_univ x.some) fun y _ _ ↦ hall y)

end TopologyByExample.OrdinalTopologySpace
