/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Pairing
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.FreeHechler.OpenCover
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Synchronising free sets

Match stems on a countable ordinal. When a dense set on one side requires new points,
avoid the promises from the other sides, including the sets of predecessors of their high
stem points. A finite colouring of the countable ordinal lists these obstructions.
A finite part of such a colouring either witnesses that a colour class is unbounded
for the relation, or permits a suitable condition in the dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {δ S T O R R' e e' p q D s F : ZFSet.{u}}

/-- The data of the two free set orders agree on the countable ordinal `δ`. -/
structure Agree (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (S T δ : ZFSet.{u}) : Prop where
  /-- The common initial segment is countable in the first model. -/
  left : δ ∈ aleph1In V
  /-- It is also countable in the second model. -/
  right : δ ∈ aleph1In W
  /-- The two models share at least one ordinal below `δ`. -/
  nonempty : δ ≠ ∅
  /-- The two relations coincide below `δ`. -/
  relation : ∀ x ∈ δ, ∀ y ∈ δ, ZFSet.pair x y ∈ S ↔ ZFSet.pair x y ∈ T
  /-- Finite subsets of `δ` admit bounds in one order if and only if they do in the other. -/
  bounded : ∀ c ∈ finSubsetsIn V δ,
    (∃ z ∈ aleph1In V, ∀ x ∈ c, ZFSet.pair x z ∈ S) ↔
      ∃ z ∈ aleph1In W, ∀ x ∈ c, ZFSet.pair x z ∈ T

/-- Agreement is symmetric, including the condition on internal finite sets. -/
theorem Agree.symm (h : Agree V W S T δ) : Agree W V T S δ := by
  refine ⟨h.right, h.left, h.nonempty, fun x hx y hy ↦ (h.relation x hx y hy).symm,
    fun c hc ↦ (h.bounded _ ?_).symm⟩
  rwa [mem_finSubsetsIn_iff (trans aleph1In_mem h.left),
    ← mem_finSubsetsIn_iff (trans aleph1In_mem h.right)]

/-- A finite part and its promises. -/
@[expose] def Code (V : Set ZFSet.{u}) [TransitiveModel V] (S e p s F : ZFSet.{u}) : Prop :=
  s ∈ freeParts V S ∧ F ∈ promises V S ∧ ZFSet.pair p (ZFSet.pair s F) ∈ e

/-- The stems of the conditions agree on `δ`. -/
@[expose] def Match (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (S T e e' δ p q : ZFSet.{u}) : Prop :=
  ∃ s F t H, Code V S e p s F ∧ Code W T e' q t H ∧ s ∩ δ = t ∩ δ

/-- Meet the dense set while avoiding any finite family of external obstructions.
Every finite piece of an obstruction below `δ` must have a common bound. -/
theorem meet_avoiding (h : IsCopy (freeParts V S) (promises V S) R O e) (he : e ∈ V)
    (hr : R ∈ V) (ho : O ∈ V) (hp : p ∈ O) (hc : Code V S e p s F) (hd : D ∈ V)
    (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R) (pre : Hechler.IsPre O R)
    (hδ₁ : δ ∈ aleph1In V) (hne : δ ≠ ∅) (hs : Thin V S)
    {U : Set ZFSet.{u}} (hu : U.Finite)
    (hbnd : ∀ z ∈ U, ∀ c ∈ finSubsetsIn V δ, c ⊆ z →
      ∃ a ∈ aleph1In V, ∀ x ∈ c, ZFSet.pair x a ∈ S) :
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∃ t H, Code V S e r t H ∧
      ∀ x ∈ t, x ∈ δ → x ∉ s → ∀ z ∈ U, x ∉ z := by
  classical
  have hw := aleph1In_mem (M := V)
  have hδ := trans hw hδ₁
  have hB := boundedSets_mem hs.mem
  have hA := freeParts_mem hs.mem
  have hP := promises_mem hs.mem
  have hL := finSubsetsIn_mem hδ
  have hpv := trans ho hp
  have hsv := (mem_freeParts.mp hc.1).1
  have hS := hs.mem
  obtain ⟨U', -, ⟨n, f, -, -, hfn, hfs⟩, heU⟩ :=
    exists_isFiniteIn_of_finite hu fun _ _ ↦ Set.mem_univ _
  let m := zfNat.{u} n
  have hm : m ∈ V := zfNat_mem n
  let P (B : ZFSet.{u}) := (∃ c ∈ finSubsetsIn V δ, ∃ i ∈ m, (∀ x ∈ c, ZFSet.pair x i ∈ B) ∧
    ¬ ∃ z ∈ aleph1In V, ∀ x ∈ c, ZFSet.pair x z ∈ S) ∨
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∃ t ∈ freeParts V S, ∃ H ∈ promises V S,
      ZFSet.pair r (ZFSet.pair t H) ∈ e ∧ ∀ x ∈ t, x ∈ δ → x ∉ s → ZFSet.pair x m ∈ B
  have hcover (g) (hg : g ∈ V) (hgn : ZFSet.IsFunc δ (insert m m) g) :
      ∃ B ∈ finSubsetsIn V g, P B := by
    have graph {X : Set ZFSet.{u}} (hx : X.Finite) (hxδ : ∀ x ∈ X, x ∈ δ) :
        ∃ B ∈ finSubsetsIn V g, ∀ x ∈ X, ZFSet.pair x (apply g x) ∈ B := by
      obtain ⟨B, hb, hbe⟩ := exists_mem_finSubsetsIn hg
        (hx.image fun x ↦ ZFSet.pair x (apply g x)) fun _ ⟨x, h, e⟩ ↦
          e ▸ (Hechler.mem_iff_apply hgn (hxδ _ h)).mpr rfl
      exact ⟨_, hb, fun x h ↦ (hbe _).mpr ⟨x, h, rfl⟩⟩
    let A i := ZFSet.sep (fun x ↦ apply g x = i) δ
    have hAs (i) (hi : i ∈ m) : A i ∈ V :=
      sep_mem_of_definable (by have := trans hm hi; zfdef) hδ
    by_cases good : ∀ i ∈ m, A i ∈ boundedSets V S
    · obtain ⟨G, hG, heG⟩ := exists_mem_finSubsetsIn hB ((finite_zfNat n).image A)
        fun _ ⟨i, hi, e⟩ ↦ e ▸ good i hi
      have hFG := union_mem_finSubsetsIn hB hc.2.1 hG
      obtain ⟨b, hb, hbe⟩ := h.surj _ hc.1 _ hFG
      obtain ⟨r, hrd, hrb⟩ := dense b hb
      obtain ⟨t, htf, H, hH, het⟩ := h.total _ (pre.left hrb)
      have hrb' := (h.le_iff _ (pre.left hrb) _ hb _ htf _ hc.1 _ hH _ hFG het hbe).mp hrb
      have hbp := (h.le_iff _ hb _ hp _ hc.1 _ hc.1 _ hFG _ hc.2.1 hbe hc.2.2).mpr
        ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h h' ↦ (h' h).elim⟩
      obtain ⟨B, hBg, hBi⟩ := graph ((mem_freeParts.mp htf).2.2.1.inter_of_left
        {x | x ∈ δ}) fun _ h ↦ h.2
      refine ⟨_, hBg, .inr ⟨r, hrd, pre.trans _ _ _ hrb hbp, t, htf, H, hH, het,
        fun x hx hxd hxs ↦ ?_⟩⟩
      rcases ZFSet.mem_insert_iff.mp (apply_mem_codomain hgn hxd) with heq | hi
      · simpa only [heq] using hBi x ⟨hx, hxd⟩
      · exact (hrb'.2.2 x hx hxs _ (ZFSet.mem_union.mpr (.inr
          ((heG _).mpr ⟨_, hi, rfl⟩))) (ZFSet.mem_sep.mpr ⟨hxd, rfl⟩)).elim
    · push Not at good
      obtain ⟨i, hi, hn⟩ := good
      have hiA : A i ⊆ aleph1In V := ZFSet.sep_subset.trans
        (isOrdinal_aleph1In.isTransitive _ hδ₁)
      obtain ⟨c, -, hn'⟩ := not_forall₂.mp
        (fun hb ↦ hn (mem_boundedSets.mpr ⟨hAs i hi, hiA, hb⟩))
      obtain ⟨hca, hn'⟩ := not_imp.mp hn'
      obtain ⟨hcf, hn'⟩ := not_imp.mp hn'
      have hcδ : c ⊆ δ := hca.trans ZFSet.sep_subset
      obtain ⟨B, hBg, hBi⟩ := graph hcf fun _ h ↦ hcδ h
      refine ⟨_, hBg, .inl ⟨c, mem_finSubsetsIn_of_finite hδ hcf hcδ, i, hi,
        fun x hx ↦ ?_, fun ⟨z, hz, hzc⟩ ↦ hn' ⟨z, hz, fun x hx ↦
          ⟨hs.lt _ _ (hzc _ hx), hzc _ hx⟩⟩⟩⟩
      simpa only [(ZFSet.mem_sep.mp (hca hx)).2] using hBi x hx
  let g (x : ZFSet.{u}) := if h : ∃ i ∈ m, x ∈ apply f i then h.choose else m
  have hg (x) (_ : x ∈ δ) : g x ∈ insert m m := by
    unfold g
    split
    · exact ZFSet.mem_insert_of_mem _ (Exists.choose_spec ‹∃ i ∈ m, x ∈ apply f i›).1
    · exact ZFSet.mem_insert _ _
  obtain ⟨B, -, hP, hb⟩ := external_open_cover hδ (insert_mem hm hm)
    (isCountableIn_of_mem_aleph1In hδ₁)
    (isCountableIn_of_finite (insert_mem hm hm) (finite_zfNat (n + 1))) hne
    (P := P) (by unfold P; zfdef) hcover hg
  rcases hP with ⟨c, hc', i, hi, hic, hn⟩ | ⟨r, hrd, hrp, t, htt, H, hH, het, hx⟩
  · refine (hn (hbnd _ ((heU _).mp (apply_mem_codomain hfn hi)) c hc' ?_)).elim
    have hsub : c ⊆ apply f i := by
      intro x h
      have heq := hb _ _ (hic x h)
      unfold g at heq
      split at heq
      · subst i
        exact (Exists.choose_spec ‹∃ i ∈ m, x ∈ apply f i›).2
      · exact (ZFSet.mem_irrefl _ (heq ▸ hi : m ∈ m)).elim
    exact hsub
  · refine ⟨r, hrd, hrp, t, H, ⟨htt, hH, het⟩, fun x hxd hxt hxs z hz hxz ↦ ?_⟩
    obtain ⟨i, hi, hiz⟩ := hfs z ((heU z).mpr hz)
    have hg' : ∃ i ∈ m, x ∈ apply f i :=
      ⟨i, hi, by rw [apply_eq_of_mem (isFunction_of_isFunc hfn) hiz]; exact hxz⟩
    have heq := hb _ _ (hx x hxd hxt hxs)
    rw [show g x = hg'.choose from dite_eq_left hg'] at heq
    exact ZFSet.mem_irrefl _ (heq ▸ hg'.choose_spec.1)

/-- The part of a free stem seen on the common ordinal is free in either model. -/
theorem Agree.restrict (h : Agree V W S T δ) (hs : s ∈ freeParts V S) :
    s ∩ δ ∈ freeParts W T := by
  obtain ⟨-, -, hf, hc⟩ := mem_freeParts.mp hs
  have hsub : s ∩ δ ⊆ aleph1In W := fun _ hx ↦
    isOrdinal_aleph1In.isTransitive _ h.right (ZFSet.mem_inter.mp hx).2
  have hfin : {x | x ∈ s ∩ δ}.Finite := hf.subset fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  refine mem_freeParts.mpr ⟨mem_of_mem_finSubsetsIn aleph1In_mem
    (mem_finSubsetsIn_of_finite aleph1In_mem hfin hsub), hsub, hfin, fun x hx y hy hxy hyx ↦ ?_⟩
  obtain ⟨hxs, hxd⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hys, hyd⟩ := ZFSet.mem_inter.mp hy
  exact hc _ hxs _ hys hxy ((h.relation _ hxd _ hyd).mpr hyx)

/-- A matching condition contributes its promises and the predecessor sets of its
stem points. Avoiding these obstructions suffices to extend the match. -/
theorem obstacles (h : IsCopy (freeParts V S) (promises V S) R O e)
    (h' : IsCopy (freeParts W T) (promises W T) R' O e') (pre : Hechler.IsPre O R)
    (hp : p ∈ O) (hq : q ∈ O) (hc : Code V S e p s F)
    (hm : Match V W S T e e' δ p q) (ha : Agree V W S T δ) (ht : Thin W T) :
    ∃ U : Set ZFSet.{u}, U.Finite ∧
      (∀ z ∈ U, ∀ c ∈ finSubsetsIn V δ, c ⊆ z →
        ∃ a ∈ aleph1In V, ∀ x ∈ c, ZFSet.pair x a ∈ S) ∧
      ∀ r a A, ZFSet.pair r p ∈ R → Code V S e r a A →
        (∀ x ∈ a, x ∈ δ → x ∉ s → ∀ z ∈ U, x ∉ z) →
        ∃ z, ZFSet.pair z q ∈ R' ∧ Match V W S T e e' δ r z := by
  obtain ⟨s', F', t, H, hd, hc', hst⟩ := hm
  have hss := ((h.le_iff _ hp _ hp _ hc.1 _ hd.1 _ hc.2.1 _ hd.2.1
    hc.2.2 hd.2.2).mp (pre.refl _ hp)).1
  have hss' := ((h.le_iff _ hp _ hp _ hd.1 _ hc.1 _ hd.2.1 _ hc.2.1
    hd.2.2 hc.2.2).mp (pre.refl _ hp)).1
  have heq : s' = s := ZFSet.ext fun _ ↦ ⟨(hss ·), (hss' ·)⟩
  subst s'
  obtain ⟨-, htw, htf, htf'⟩ := mem_freeParts.mp hc'.1
  let L y := ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ T) (aleph1In W)
  have hB := boundedSets_mem ht.mem
  obtain ⟨U, hu, hul⟩ := exists_mem_finSubsetsIn hB (htf.image L)
    fun _ ⟨_, hy, eq⟩ ↦ eq ▸ ht.preds_mem (htw hy)
  have hU := union_mem_finSubsetsIn hB hc'.2.1 hu
  refine ⟨{z | z ∈ H ∪ U}, finite_of_mem_finSubsetsIn hB hU, ?_, ?_⟩
  · intro z hz c hcf hcz
    have hwδ := trans aleph1In_mem ha.right
    obtain ⟨hcd, hfin⟩ := (mem_finSubsetsIn_iff (trans aleph1In_mem ha.left)).mp hcf
    obtain ⟨a, hwa, hac⟩ :=
      (mem_boundedSets.mp (subset_of_mem_finSubsetsIn hB hU hz)).2.2 _
        (mem_of_mem_finSubsetsIn hwδ (mem_finSubsetsIn_of_finite hwδ hfin hcd)) hcz hfin
    exact (ha.bounded c hcf).mpr ⟨a, hwa, fun x hx ↦ (hac x hx).2⟩
  · intro r a A hrp hca hav
    have hsa := ((h.le_iff _ (pre.left hrp) _ hp _ hca.1 _ hc.1 _ hca.2.1 _ hc.2.1
      hca.2.2 hc.2.2).mp hrp).1
    obtain ⟨_, hw, hf, hfree⟩ := mem_freeParts.mp (ha.restrict hca.1)
    have hδ := (isOrdinal_aleph1In.mem ha.right).isTransitive
    have hsd {x} (hx : x ∈ δ) : x ∈ s ↔ x ∈ t := by
      have h : x ∈ s ∩ δ ↔ x ∈ t ∩ δ := by rw [hst]
      simpa only [ZFSet.mem_inter, hx, and_true] using h
    have hby : t ∪ (a ∩ δ) ∈ freeParts W T := by
      have hsub : t ∪ (a ∩ δ) ⊆ aleph1In W :=
        fun _ h ↦ (ZFSet.mem_union.mp h).elim (htw ·) (hw ·)
      have hfin : {x | x ∈ t ∪ (a ∩ δ)}.Finite := (htf.union hf).subset fun _ h ↦
        ZFSet.mem_union.mp h
      refine mem_freeParts.mpr ⟨mem_of_mem_finSubsetsIn aleph1In_mem
        (mem_finSubsetsIn_of_finite aleph1In_mem hfin hsub), hsub, hfin, fun x hx y hy hxy hT ↦ ?_⟩
      rcases ZFSet.mem_union.mp hy with hyt | hyd
      · by_cases hxt : x ∈ t
        · exact htf' _ hxt _ hyt hxy hT
        obtain ⟨hxa, hxd⟩ := ZFSet.mem_inter.mp ((ZFSet.mem_union.mp hx).resolve_left hxt)
        exact hav _ hxa hxd (mt (hsd hxd).mp hxt) _
          (ZFSet.mem_union.mpr (.inr ((hul _).mpr ⟨y, hyt, rfl⟩)))
          (ZFSet.mem_sep.mpr ⟨hw (ZFSet.mem_inter.mpr ⟨hxa, hxd⟩), hT⟩)
      · have hxd := hδ _ (ZFSet.mem_inter.mp hyd).2 hxy
        exact hfree _ ((ZFSet.mem_union.mp hx).elim (fun hxt ↦
          ZFSet.mem_inter.mpr ⟨hsa ((hsd hxd).mpr hxt), hxd⟩) id) _ hyd hxy hT
    obtain ⟨z, hz, hzb⟩ := h'.surj _ hby _ hc'.2.1
    refine ⟨z, (h'.le_iff _ hz _ hq _ hby _ hc'.1 _ hc'.2.1 _ hc'.2.1
      hzb hc'.2.2).mpr ⟨fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx), fun _ hx ↦ hx, ?_⟩,
      a, A, _, H, hca, ⟨hby, hc'.2.1, hzb⟩, ?_⟩
    · intro x hx hxt y hy
      obtain ⟨hxa, hxd⟩ := ZFSet.mem_inter.mp ((ZFSet.mem_union.mp hx).resolve_left hxt)
      exact hav _ hxa hxd (mt (hsd hxd).mp hxt) _ (ZFSet.mem_union.mpr (.inl hy))
    · refine ZFSet.ext fun x ↦ ⟨fun h ↦ ZFSet.mem_inter.mpr
        ⟨ZFSet.mem_union.mpr (.inr h), (ZFSet.mem_inter.mp h).2⟩, fun h ↦ ?_⟩
      obtain ⟨hx, hxd⟩ := ZFSet.mem_inter.mp h
      exact (ZFSet.mem_union.mp hx).elim
        (fun hxt ↦ ZFSet.mem_inter.mpr ⟨hsa ((hsd hxd).mpr hxt), hxd⟩) id

/-- Free stems can be synchronised while testing all conditions entirely supported by `δ`. -/
theorem projects {K : ZFSet.{u}} (h : IsCopy (freeParts V S) (promises V S) R O e)
    (h' : IsCopy (freeParts W T) (promises W T) R' O e') (he : e ∈ V)
    (hr : R ∈ V) (ho : O ∈ V) (pre : Hechler.IsPre O R)
    (ha : Agree V W S T δ) (hs : Thin V S) (ht : Thin W T) (hk : K ⊆ O)
    (agree : ∀ i ∈ K, ∃ t H, Code V S e i t H ∧ Code W T e' i t H ∧ t ⊆ δ ∧
      ∀ z ∈ H, z ⊆ δ) :
    Pairing.Projects V O R R' K (Match V W S T e e' δ) where
  meet p hp q hq hm D hd hD := by
    obtain ⟨s, hs', F, hf, hc⟩ := h.total _ hp
    have hc' : Code V S e p s F := ⟨hs', hf, hc⟩
    obtain ⟨U, hu, hb, hmatch⟩ := obstacles h h' pre hp hq hc' hm ha ht
    obtain ⟨r, hrd, hrp, a, A, hca, hav⟩ :=
      meet_avoiding h he hr ho hp hc' hd hD pre ha.left ha.nonempty hs hu hb
    obtain ⟨z, hz, hmatch⟩ := hmatch r a A hrp hca hav
    exact ⟨r, hrd, z, hrp, hz, hmatch⟩
  test p hp q hq hm i hi hpi := by
    obtain ⟨s, F, t, H, hc, hc', hst⟩ := hm
    obtain ⟨a, A, ha, ha', haδ, hAδ⟩ := agree i hi
    have hle := (h.le_iff _ hp _ (hk hi) _ hc.1 _ ha.1 _ hc.2.1 _ ha.2.1 hc.2.2 ha.2.2).mp hpi
    have hHA := union_mem_finSubsetsIn (boundedSets_mem ht.mem) hc'.2.1 ha'.2.1
    obtain ⟨b, hb, hbt⟩ := h'.surj _ hc'.1 _ hHA
    refine ⟨b, (h'.le_iff _ hb _ hq _ hc'.1 _ hc'.1 _ hHA _ hc'.2.1 hbt hc'.2.2).mpr
      ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h h' ↦ (h' h).elim⟩,
      (h'.le_iff _ hb _ (hk hi) _ hc'.1 _ ha'.1 _ hHA _ ha'.2.1 hbt ha'.2.2).mpr
      ⟨fun _ h ↦ ?_, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun x hx hxa z hz hxz ↦ ?_⟩⟩
    · exact (ZFSet.mem_inter.mp (hst ▸ ZFSet.mem_inter.mpr ⟨hle.1 h, haδ h⟩ : _ ∈ t ∩ δ)).1
    · have hxd : x ∈ s ∩ δ := hst ▸ ZFSet.mem_inter.mpr ⟨hx, hAδ z hz hxz⟩
      exact hle.2.2 x (ZFSet.mem_inter.mp hxd).1 hxa z hz hxz

end TopologyByExample.Forcing.FreePoset
