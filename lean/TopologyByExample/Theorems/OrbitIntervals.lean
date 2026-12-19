/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointOrbits
public import TopologyByExample.Theorems.ClosedPointQuotient
import all TopologyByExample.Theorems.BiconnectedFiniteRemoval
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Order.Preorder.Finite
import Mathlib.Topology.Piecewise

/-!
# Intervals between translates of a cut point

A moving cut point in a locally connected space with an abelian homeomorphism
group and finitely many orbits gives an open interval with a dense set of
translates of that point. A path crossing the interval visits all those
translates. Closed specialisations then give a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OrbitIntervals

variable {X : Type*} [TopologicalSpace X] {p : X} {L R : Set X}

private structure Cut (p : X) (L R : Set X) : Prop where
  left : IsOpen L
  right : IsOpen R
  disj : Disjoint L R
  cover : L ∪ R = {p}ᶜ

private theorem Cut.swap (c : Cut p L R) : Cut p R L :=
  ⟨c.right, c.left, c.disj.symm, (union_comm ..).trans c.cover⟩

private theorem Cut.ne (c : Cut p L R) {x : X} (hx : x ∈ L) : x ≠ p :=
  show x ∈ ({p} : Set X)ᶜ by rw [← c.cover]; exact Or.inl hx

private theorem Cut.alt (c : Cut p L R) {x : X} (hx : x ≠ p) : x ∈ L ∨ x ∈ R :=
  show x ∈ L ∪ R by rw [c.cover]; exact hx

private theorem Cut.sep (c : Cut p L R) : SeparatedPair L R :=
  ⟨c.disj.closure_right c.left, c.disj.symm.closure_right c.right⟩

private theorem Cut.cl (c : Cut p L R) : closure L ⊆ insert p L := by
  intro x hx
  exact or_iff_not_imp_left.mpr fun h ↦
    (c.alt h).resolve_right fun hr ↦ disjoint_left.mp c.sep.2 hr hx

private theorem Cut.stay (c : Cut p L R) {S : Set X} (hs : IsPreconnected S)
    (hp : p ∉ S) {x : X} (hx : x ∈ S) (hl : x ∈ L) : S ⊆ L := by
  have sub : S ⊆ L ∪ R := by rw [c.cover]; exact fun _ h e ↦ hp ((show _ = p from e) ▸ h)
  exact (subset_left_or_right_of_separatedPair hs sub c.sep).resolve_right fun h ↦
    disjoint_left.mp c.disj hl (h hx)

private theorem not_compact_open [hn : NowhereLocallyCompactSpace X] {U K : Set X}
    (ho : IsOpen U) (hu : U.Nonempty) (hk : IsCompact K) (hs : U ⊆ K) : False :=
  (hu.mono (interior_maximal hs ho)).ne_empty (hn.out K hk)

private theorem exists_cut [PreconnectedSpace X] [NowhereLocallyCompactSpace X]
    (hc : ¬ IsPreconnected ({p}ᶜ : Set X)) :
    ∃ L R, Cut p L R ∧ L.Nonempty ∧ R.Nonempty := by
  unfold IsPreconnected at hc
  push Not at hc
  obtain ⟨L, R, hl, hr, hcov, ⟨x, hx, hxL⟩, ⟨y, hy, hyR⟩, hd⟩ := hc
  have hsub : L ∩ R ⊆ {p} := by
    intro z hz
    by_contra hn
    exact notMem_empty z (hd ▸ (show z ∈ ({p} : Set X)ᶜ ∩ (L ∩ R) from ⟨hn, hz⟩))
  have hmiss : p ∉ L ∪ R := by
    intro h
    obtain ⟨z, -, hz⟩ := isPreconnected_univ L R hl hr (by grind)
      ⟨x, mem_univ x, hxL⟩ ⟨y, mem_univ y, hyR⟩
    exact not_compact_open (hl.inter hr) ⟨z, hz⟩ isCompact_singleton hsub
  refine ⟨L, R, ⟨hl, hr, disjoint_left.mpr fun z hL hR ↦ ?_, ?_⟩, ⟨x, hxL⟩, ⟨y, hyR⟩⟩
  · have hzp : z = p := hsub ⟨hL, hR⟩
    exact hmiss (Or.inl (hzp ▸ hL))
  · exact Subset.antisymm (fun z hz e ↦ hmiss ((show z = p from e) ▸ hz)) hcov

section Abelian

variable [AbelianHomeomorphismGroup X]

private theorem commute (f g : X ≃ₜ X) (x : X) : f (g x) = g (f x) :=
  congrArg (fun k : X ≃ₜ X ↦ k x) (AbelianHomeomorphismGroup.out g f)

-- A homeomorphism localised to a set must commute with every translate.
private theorem patch_fixed {E : Set X} (h g : X ≃ₜ X)
    (he : ∀ x, h x ∈ E ↔ x ∈ E) (hb : ∀ x ∈ frontier E, h x = x)
    (hg : ∀ x ∈ E, g x ∉ E) (x : X) (hx : x ∈ E) : h x = x := by
  classical
  have hs (y : X) : h.symm y ∈ E ↔ y ∈ E := by
    simpa only [h.apply_symm_apply] using (he (h.symm y)).symm
  let k : X ≃ₜ X :=
    { toFun := E.piecewise h id
      invFun := E.piecewise h.symm id
      left_inv := fun y ↦ by by_cases hy : y ∈ E <;> simp [piecewise, hy, he]
      right_inv := fun y ↦ by by_cases hy : y ∈ E <;> simp [piecewise, hy, hs]
      continuous_toFun := h.continuous.piecewise hb continuous_id
      continuous_invFun := h.symm.continuous.piecewise
        (fun y hy ↦ h.symm_apply_eq.mpr (hb y hy).symm) continuous_id }
  have eq := commute g k x
  have h₁ : k x = h x := piecewise_eq_of_mem E h id hx
  have h₂ : k (g x) = g x := piecewise_eq_of_notMem E h id (hg _ hx)
  exact g.injective (by rw [← h₁, eq, h₂])

end Abelian

section Geometry

variable [PreconnectedSpace X]

private theorem Cut.pc (c : Cut p L R) : IsPreconnected (insert p L) :=
  isPreconnected_insert_of_separatedPair c.swap.cover c.swap.sep

private theorem Cut.move (c : Cut p L R) (h : X ≃ₜ X) (hp : h.symm p ∈ R)
    {A B : Set X} (d : Cut p A B) (ha : h p ∈ A) :
    MapsTo h (insert p L) A := by
  have hm : p ∉ h '' insert p L := by
    rintro ⟨y, hy, he⟩
    rw [← he, h.symm_apply_apply] at hp
    exact hy.elim (fun h' ↦ c.swap.ne hp h') fun h' ↦ disjoint_left.mp c.disj h' hp
  exact image_subset_iff.mp (d.stay (c.pc.image h h.continuous.continuousOn) hm
    (mem_image_of_mem h (mem_insert p L)) ha)

section Sides

variable [LocallyConnectedSpace X] [AbelianHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X] [NowhereLocallyCompactSpace X]

-- An invariant missing side would be finite. Close a missing side under the
-- stabiliser of the cut point, using local connectedness to keep it clopen there.
private theorem Cut.meet (c : Cut p L R) (g : X ≃ₜ X) (hg : g p ≠ p)
    (hl : L.Nonempty) : ∃ k : X ≃ₜ X, k p ∈ L := by
  by_contra! hn
  let E := {x : X | ∃ h : X ≃ₜ X, h p = p ∧ h x ∈ L}
  let F := {x : X | x ≠ p ∧ x ∉ E}
  have he : IsOpen E := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro x ⟨h, hp, hx⟩
    exact ⟨h ⁻¹' L, fun y hy ↦ ⟨h, hp, hy⟩, c.left.preimage h.continuous, hx⟩
  have hmiss (k : X ≃ₜ X) : k p ∉ E := fun ⟨h, _, hh⟩ ↦ hn (k.trans h) hh
  have hpe : p ∉ E := hmiss (Homeomorph.refl X)
  have hf : IsOpen F := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro x ⟨hxp, hx⟩
    have hm : x ∈ L ∪ R := c.alt hxp
    let C := connectedComponentIn (L ∪ R) x
    refine ⟨C, fun y hy ↦ ⟨?_, ?_⟩, (c.left.union c.right).connectedComponentIn,
      mem_connectedComponentIn hm⟩
    · exact (connectedComponentIn_subset _ _ hy).elim c.ne c.swap.ne
    rintro ⟨h, hp, hy'⟩
    have hnot : p ∉ h '' C := by
      rintro ⟨z, hz, hz'⟩
      exact ((connectedComponentIn_subset _ _ hz).elim c.ne c.swap.ne)
        (h.injective (hz'.trans hp.symm))
    have sub := c.stay (isPreconnected_connectedComponentIn.image h h.continuous.continuousOn)
      hnot (mem_image_of_mem h hy) hy'
    exact hx ⟨h, hp, sub (mem_image_of_mem h (mem_connectedComponentIn hm))⟩
  have d : Cut p E F := by
    refine ⟨he, hf, disjoint_left.mpr fun x hx h ↦ h.2 hx, ?_⟩
    ext x
    change (x ∈ E ∨ x ≠ p ∧ x ∉ E) ↔ x ≠ p
    grind
  have disj (k : X ≃ₜ X) (hk : k p ≠ p) (x : X) (hx : x ∈ E) : k x ∉ E :=
    (d.move k ⟨fun h ↦ hk ((k.symm_apply_eq.mp h).symm), hmiss k.symm⟩ d.swap
      ⟨hk, hmiss k⟩ (mem_insert_of_mem p hx)).2
  have fix (h : X ≃ₜ X) (hp : h p = p) (x : X) (hx : x ∈ E) : h x = x := by
    refine patch_fixed h g ?_ ?_ (disj g hg) x hx
    · intro y
      constructor
      · rintro ⟨k, hk, hky⟩
        exact ⟨h.trans k, by simp [hp, hk], hky⟩
      rintro ⟨k, hk, hky⟩
      exact ⟨h.symm.trans k, by simp [h.symm_apply_eq.mpr hp.symm, hk], by simpa⟩
    · intro y hy
      rw [he.frontier_eq] at hy
      rwa [((d.cl hy.1).resolve_right hy.2)]
  have hi : InjOn (Quotient.mk (homeoOrbitSetoid X)) E := by
    intro x hx y hy hxy
    obtain ⟨h, rfl⟩ := Quotient.exact hxy
    exact (fix h (by_contra fun hn' ↦ disj h hn' x hx hy) x hx).symm
  have := FinitelyManyOrbitsSpace.out (X := X)
  have fin := (Set.toFinite _).of_finite_image hi
  exact not_compact_open he (hl.mono fun x hx ↦ ⟨Homeomorph.refl X, rfl, hx⟩)
    fin.isCompact Subset.rfl

private theorem Cut.preserves (c : Cut p L R) (g : X ≃ₜ X) (hg : g p ≠ p)
    (h : X ≃ₜ X) (hp : h p = p) (x : X) : h x ∈ L ↔ x ∈ L := by
  have aux (k : X ≃ₜ X) (hk : k p = p) : MapsTo k L L := by
    intro y hy
    by_contra hm
    have d : Cut p (L ∩ k ⁻¹' R) (R ∪ k ⁻¹' L) := by
      refine ⟨c.left.inter (c.right.preimage k.continuous),
        c.right.union (c.left.preimage k.continuous), ?_, ?_⟩
      · exact disjoint_left.mpr fun z hz h' ↦ h'.elim
          (disjoint_left.mp c.disj hz.1)
          (fun hv ↦ disjoint_left.mp c.disj hv hz.2)
      ext z
      constructor
      · rintro (⟨hz, -⟩ | hz | hz)
        · exact c.ne hz
        · exact c.swap.ne hz
        · exact fun he ↦ c.ne hz ((congrArg k he).trans hk)
      intro hz
      have hn : k z ≠ p := fun he ↦ hz (k.injective (he.trans hk.symm))
      exact (c.alt hz).elim (fun hL ↦ (c.alt hn).elim
        (fun h' ↦ Or.inr (Or.inr h')) (fun h' ↦ Or.inl ⟨hL, h'⟩))
        (fun hR ↦ Or.inr (Or.inl hR))
    obtain ⟨f, hf, hf'⟩ := d.meet g hg ⟨y, hy,
      (c.alt (fun he ↦ c.ne hy (k.injective (he.trans hk.symm)))).resolve_left hm⟩
    have eq : k (f p) = f p := by rw [commute, hk]
    exact disjoint_left.mp c.disj hf (eq ▸ (show k (f p) ∈ R from hf'))
  exact ⟨fun hx ↦ by simpa using aux h.symm (h.symm_apply_eq.mpr hp.symm) hx,
    fun hx ↦ aux h hp hx⟩

end Sides

private def Pos (p : X) (L R : Set X) (t : X ≃ₜ X) : Prop :=
  t p ∈ R ∧ t.symm p ∈ L

private def gap (L R : Set X) (t : X ≃ₜ X) : Set X := R ∩ t.symm ⁻¹' L

omit [PreconnectedSpace X] in
private theorem Cut.gap_open (c : Cut p L R) (t : X ≃ₜ X) : IsOpen (gap L R t) :=
  c.right.inter (c.left.preimage t.symm.continuous)

omit [PreconnectedSpace X] in
private theorem Cut.gap_cl (c : Cut p L R) (t : X ≃ₜ X) :
    closure (gap L R t) ⊆ insert p (insert (t p) (gap L R t)) := by
  intro x hx
  have h₁ := c.swap.cl (closure_mono (show gap L R t ⊆ R from inter_subset_left) hx)
  have hsub : gap L R t ⊆ t.symm ⁻¹' closure L :=
    inter_subset_right.trans (preimage_mono subset_closure)
  have h₂ : t.symm x ∈ closure L :=
    closure_minimal hsub (isClosed_closure.preimage t.symm.continuous) hx
  rcases h₁ with h | h
  · exact Or.inl h
  exact Or.inr ((c.cl h₂).imp (fun e ↦ t.symm_apply_eq.mp e) (fun h' ↦ ⟨h, h'⟩))

private theorem Cut.forward (c : Cut p L R) {t : X ≃ₜ X} (ht : Pos p L R t) :
    MapsTo t (insert p R) R :=
  c.swap.move t ht.2 c.swap ht.1

private theorem Cut.backward (c : Cut p L R) {t : X ≃ₜ X} (ht : Pos p L R t) :
    MapsTo t.symm (insert p L) L :=
  c.move t.symm ht.1 c ht.2

private theorem Cut.gap_nonempty (c : Cut p L R) {t : X ≃ₜ X} (ht : Pos p L R t) :
    (gap L R t).Nonempty := by
  have cov : (univ : Set X) ⊆ R ∪ t.symm ⁻¹' L := by
    intro x _
    by_cases e : x = p
    · exact Or.inr (e.symm ▸ ht.2)
    exact (c.alt e).elim (fun h ↦ Or.inr (c.backward ht (mem_insert_of_mem p h))) Or.inl
  obtain ⟨x, -, hx⟩ := isPreconnected_univ R (t.symm ⁻¹' L) c.right
    (c.left.preimage t.symm.continuous) cov ⟨t p, trivial, ht.1⟩ ⟨p, trivial, ht.2⟩
  exact ⟨x, hx⟩

private theorem Cut.pos_of_meet (c : Cut p L R)
    {g h : X ≃ₜ X} (hg : g p ∈ L) (hh : h p ∈ R) : ∃ t, Pos p L R t := by
  rcases c.alt (x := g.symm p) (fun e ↦ c.ne hg (g.symm_apply_eq.mp e).symm) with h₁ | h₁
  · rcases c.alt (x := h.symm p) (fun e ↦ c.swap.ne hh (h.symm_apply_eq.mp e).symm) with h₂ | h₂
    · exact ⟨h, hh, h₂⟩
    exact ⟨g.trans h.symm, c.move h.symm hh c.swap h₂ (mem_insert_of_mem p hg),
      c.swap.move g.symm hg c h₁ (mem_insert_of_mem p hh)⟩
  exact ⟨g.symm, h₁, hg⟩

variable [AbelianHomeomorphismGroup X] {t h : X ≃ₜ X}

-- A displacement through the interval cannot send both p and its inverse image right.
private theorem Cut.pos_of_right (c : Cut p L R) {x : X} (hx : t.symm x ∈ L)
    (hh : h p ∈ R) (hy : t.symm (h x) ∈ L) : Pos p L R h := by
  refine ⟨hh, (c.alt (x := h.symm p)
    (fun e ↦ c.swap.ne hh (h.symm_apply_eq.mp e).symm)).resolve_right fun hi ↦ ?_⟩
  rw [commute t.symm h] at hy
  exact disjoint_left.mp c.disj hy (c.move h hi c.swap hh (mem_insert_of_mem p hx))

-- Each orbit point strictly between the endpoints separates them.
private theorem Cut.inner (c : Cut p L R) (ht : Pos p L R t) (hh : h p ∈ gap L R t) :
    Pos p L R h ∧ h.symm (t p) ∈ R ∧ gap L R h ⊆ gap L R t := by
  have pos : Pos p L R h := c.pos_of_right ht.2 hh.1 hh.2
  have sub : MapsTo h.symm (t '' insert p R) R := by
    have miss : p ∉ h.symm '' (t '' insert p R) := by
      rintro ⟨_, ⟨z, hz, rfl⟩, he⟩
      have eq : z = t.symm (h p) := t.eq_symm_apply.mpr (h.symm_apply_eq.mp he)
      have hzL : z ∈ L := eq.symm ▸ hh.2
      exact hz.elim (c.ne hzL) (disjoint_left.mp c.disj hzL)
    have mem : h.symm (t (h p)) ∈ R := by
      rw [commute h.symm t, h.symm_apply_apply]
      exact ht.1
    exact image_subset_iff.mp (c.swap.stay
      ((c.swap.pc.image t t.continuous.continuousOn).image h.symm
        h.symm.continuous.continuousOn) miss
      (mem_image_of_mem _ (mem_image_of_mem _ (mem_insert_of_mem p hh.1))) mem)
  refine ⟨pos, sub (mem_image_of_mem t (mem_insert p R)), fun x hx ↦ ⟨hx.1, ?_⟩⟩
  by_contra hnot
  have hm : t.symm x ∈ insert p R := or_iff_not_imp_left.mpr fun e ↦
    (c.alt e).resolve_left hnot
  exact disjoint_left.mp c.disj hx.2 (sub ⟨_, hm, t.apply_symm_apply _⟩)

variable [LocallyConnectedSpace X] [FinitelyManyOrbitsSpace X] [NowhereLocallyCompactSpace X]

private theorem Cut.fixes_gap (c : Cut p L R) (ht : Pos p L R t) (hp : h p = p)
    {x : X} (hx : x ∈ gap L R t) : h x = x := by
  have hn := c.swap.ne ht.1
  refine patch_fixed h t ?_ ?_ ?_ x hx
  · intro y
    change (h y ∈ R ∧ t.symm (h y) ∈ L) ↔ y ∈ R ∧ t.symm y ∈ L
    rw [commute t.symm h, c.swap.preserves t hn h hp, c.preserves t hn h hp]
  · intro y hy
    rw [(c.gap_open t).frontier_eq] at hy
    rcases c.gap_cl t hy.1 with rfl | rfl | e
    · exact hp
    · rw [commute, hp]
    exact (hy.2 e).elim
  · intro y hy hmem
    have h' : t.symm (t y) ∈ L := hmem.2
    rw [t.symm_apply_apply] at h'
    exact disjoint_left.mp c.disj h' hy.1

private theorem Cut.smaller (c : Cut p L R) (ht : Pos p L R t) (hh : Pos p L R h)
    {x : X} (hx : x ∈ gap L R t) (hy : h x ∈ gap L R t) : gap L R h ⊆ gap L R t := by
  have hn : h p ≠ t p := by
    intro e
    have he : (h.trans t.symm) p = p := t.symm_apply_eq.mpr e
    exact disjoint_left.mp c.disj hy.2
      ((c.swap.preserves t (c.swap.ne ht.1) _ he x).mpr hx.1)
  refine (c.inner ht (h := h) ⟨hh.1, ?_⟩).2.2
  by_contra hnot
  have hm : t.symm (h p) ∈ R :=
    (c.alt (fun e ↦ hn (t.symm_apply_eq.mp e))).resolve_left hnot
  have sub : MapsTo h.symm (t '' insert p L) L := by
    have miss : p ∉ h.symm '' (t '' insert p L) := by
      rintro ⟨_, ⟨z, hz, rfl⟩, he⟩
      have eq : z = t.symm (h p) := t.eq_symm_apply.mpr (h.symm_apply_eq.mp he)
      have hzR : z ∈ R := eq.symm ▸ hm
      exact hz.elim (c.swap.ne hzR) (fun hl ↦ disjoint_left.mp c.disj hl hzR)
    exact image_subset_iff.mp (c.stay
      ((c.pc.image t t.continuous.continuousOn).image h.symm
        h.symm.continuous.continuousOn) miss
      (mem_image_of_mem h.symm ⟨_, mem_insert_of_mem p ht.2, t.apply_symm_apply _⟩) hh.2)
  have h' := sub (show h x ∈ t '' insert p L from
    ⟨_, mem_insert_of_mem p hy.2, t.apply_symm_apply _⟩)
  rw [h.symm_apply_apply] at h'
  exact disjoint_left.mp c.disj h' hx.1

private theorem Cut.separate (c : Cut p L R) (ht : Pos p L R t)
    (hm : ∀ s : X ≃ₜ X, Pos p L R s → gap L R s ⊆ gap L R t →
      ∀ x ∈ gap L R t, ∃ k : X ≃ₜ X, k x ∈ gap L R s)
    {x y : X} (hx : x ∈ gap L R t) (hy : y ∈ gap L R t) (hne : x ≠ y)
    (horb : Quotient.mk (homeoOrbitSetoid X) x = Quotient.mk (homeoOrbitSetoid X) y) :
    ∃ f : X ≃ₜ X, (f x ∈ L ∧ f y ∈ R) ∨ (f y ∈ L ∧ f x ∈ R) := by
  have aux (a : X ≃ₜ X) (ha : Pos p L R a) (z : X) (hz : z ∈ gap L R t)
      (hz' : a z ∈ gap L R t) : ∃ f : X ≃ₜ X, f z ∈ L ∧ f (a z) ∈ R := by
    obtain ⟨k, hk⟩ := hm a ha (c.smaller ht ha hz hz') z hz
    refine ⟨k.trans a.symm, hk.2, ?_⟩
    change a.symm (k (a z)) ∈ R
    rw [commute k a, a.symm_apply_apply]
    exact hk.1
  obtain ⟨a, rfl⟩ := Quotient.exact horb
  have hp : a p ≠ p := fun he ↦ hne (c.fixes_gap ht he hx).symm
  rcases c.alt hp with hL | hR
  · have hp' : a.symm p ∈ R :=
      (c.alt (x := a.symm p) (fun e ↦ hp (a.symm_apply_eq.mp e).symm)).resolve_left
        fun he ↦ disjoint_left.mp c.disj
          (c.swap.move a he c hL (mem_insert_of_mem p hx.1)) hy.1
    obtain ⟨f, h₁, h₂⟩ := aux a.symm ⟨hp', hL⟩ (a x) hy (by simpa)
    exact ⟨f, Or.inr ⟨h₁, by simpa using h₂⟩⟩
  obtain ⟨f, hf⟩ := aux a (c.pos_of_right hx.2 hR hy.2) x hx hy
  exact ⟨f, Or.inl hf⟩

/-- Every preconnected set joining the two endpoints contains a dense set of
translates of the cut point in a common nonempty open set. All point closures
in the closure of that open set are finite. -/
theorem exists_interval (hp : ¬ IsPreconnected ({p}ᶜ : Set X))
    {g : X ≃ₜ X} (hg : g p ≠ p) :
    ∃ (b : X) (D : Set X), IsOpen D ∧ D.Nonempty ∧
      (∀ x ∈ closure D, (closure ({x} : Set X)).Finite) ∧
      D ⊆ closure {x ∈ D | (∃ h : X ≃ₜ X, h p = x) ∧
        ∀ S : Set X, IsPreconnected S → p ∈ S → b ∈ S → x ∈ S} := by
  obtain ⟨L, R, c, hl, hr⟩ := exists_cut hp
  obtain ⟨i, hi⟩ := c.meet g hg hl
  obtain ⟨j, hj⟩ := c.swap.meet g hg hr
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  let colours := fun t : X ≃ₜ X ↦ q '' gap L R t
  obtain ⟨t, ht, hmin⟩ := Set.Finite.exists_minimalFor' colours
    {t | Pos p L R t} (Set.toFinite _) (c.pos_of_meet hi hj)
  have hs {a b : X} := c.separate (x := a) (y := b) ht (fun s hsi hsub x hx ↦ by
    obtain ⟨y, hy, he⟩ := hmin hsi (image_mono hsub) (mem_image_of_mem q hx)
    obtain ⟨k, hk⟩ := Quotient.exact he.symm
    exact ⟨k, hk.symm ▸ hy⟩)
  refine ⟨t p, gap L R t, c.gap_open t, c.gap_nonempty ht, ?_, ?_⟩
  · intro x hx
    let A := closure ({x} : Set X) ∩ gap L R t
    have inj : InjOn q A := by
      intro y hy z hz he
      by_contra hne
      obtain ⟨f, hf⟩ := hs hy.2 hz.2 hne he
      have hy' := (specializes_iff_mem_closure.mpr hy.1).map f.continuous
      have hz' := (specializes_iff_mem_closure.mpr hz.1).map f.continuous
      rcases hf with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
      · exact disjoint_left.mp c.disj (hy'.mem_open c.left h₁) (hz'.mem_open c.right h₂)
      · exact disjoint_left.mp c.disj (hz'.mem_open c.left h₁) (hy'.mem_open c.right h₂)
    have hfin : A.Finite := (Set.toFinite _).of_finite_image inj
    refine ((hfin.insert (t p)).insert p).subset fun y hy ↦ ?_
    have hsub := closure_minimal (singleton_subset_iff.mpr hx) isClosed_closure
    exact (c.gap_cl t (hsub hy)).imp_right fun h ↦ h.imp_right fun h' ↦ ⟨hy, h'⟩
  · intro x hx
    refine mem_closure_iff.mpr fun U hu hxU ↦ ?_
    obtain ⟨V, hv, vo, vx, vc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace X) x _
      ((hu.inter (c.gap_open t)).mem_nhds ⟨hxU, hx⟩)
    have hv' : ¬ InjOn q V := fun h ↦ not_compact_open vo ⟨x, vx⟩
      ((Set.toFinite _).of_finite_image h).isCompact Subset.rfl
    unfold Set.InjOn at hv'
    push Not at hv'
    obtain ⟨y, hy, z, hz, he, hne⟩ := hv'
    obtain ⟨f, hf⟩ := hs (hv hy).2 (hv hz).2 hne he
    have hpv : p ∈ f '' V := by
      by_contra hm
      have pc := vc.isPreconnected.image f f.continuous.continuousOn
      rcases hf with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
      · exact disjoint_left.mp c.disj
          (c.stay pc hm (mem_image_of_mem f hy) h₁ (mem_image_of_mem f hz)) h₂
      · exact disjoint_left.mp c.disj
          (c.stay pc hm (mem_image_of_mem f hz) h₁ (mem_image_of_mem f hy)) h₂
    have hfv : f.symm p ∈ V := by
      obtain ⟨w, hw, he⟩ := hpv
      rwa [← he, f.symm_apply_apply]
    refine ⟨f.symm p, (hv hfv).1, (hv hfv).2, ⟨f.symm, rfl⟩, fun S hS sp st ↦ ?_⟩
    obtain ⟨pos, htr, -⟩ := c.inner ht (h := f.symm) (hv hfv).2
    by_contra hm
    have hnot : p ∉ f '' S := by
      rintro ⟨w, hw, he⟩
      apply hm
      rwa [← he, f.symm_apply_apply]
    exact disjoint_left.mp c.disj
      (c.stay (hS.image f f.continuous.continuousOn) hnot
        (mem_image_of_mem f sp) pos.2 (mem_image_of_mem f st)) htr

end Geometry

/-- Separate a closed point from a closed discrete set missing it. -/
def SeparatesClosedPoints (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (D : Set X), IsClosed ({x} : Set X) → IsClosed D → IsDiscrete D →
    x ∉ D → SeparatedNhds ({x} : Set X) D

/-- A singleton is countable, so pseudonormality gives the required separation. -/
theorem separates_of_pseudonormal [PseudonormalSpace X] : SeparatesClosedPoints X :=
  fun x _ hx hd _ hn ↦ PseudonormalSpace.out (countable_singleton x) hx hd
    (disjoint_singleton_left.mpr hn)

/-- Adjoin the point to the discrete set before expanding it. -/
theorem separates_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X] :
    SeparatesClosedPoints X := by
  intro x D hx hd hi hn
  let E := D ∪ {x}
  have he : IsDiscrete E := hi.union subsingleton_singleton.isDiscrete hd hx
  obtain ⟨U, ho, hu, hdis⟩ := CollectionwiseHausdorffSpace.expand E (hd.union hx) he
  let i : E := ⟨x, Or.inr rfl⟩
  refine ⟨U i, ⋃ j ≠ i, U j, ho i, isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j,
    singleton_subset_iff.mpr (hu i), fun y hy ↦ ?_, disjoint_left.mpr ?_⟩
  · let j : E := ⟨y, Or.inl hy⟩
    have hji : j ≠ i := fun eq ↦ hn ((show y = x from congrArg Subtype.val eq) ▸ hy)
    exact mem_iUnion₂.mpr ⟨j, hji, hu j⟩
  · intro y hy hy'
    obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp hy'
    exact disjoint_left.mp (hdis hji) hj hy

private theorem SeparatesClosedPoints.pair (hs : SeparatesClosedPoints X) {x y : X}
    (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) (hne : x ≠ y) :
    SeparatedNhds ({x} : Set X) {y} :=
  hs x {y} hx hy subsingleton_singleton.isDiscrete hne

variable {T : Type*} [TopologicalSpace T]

/-- Along maps out of a sequential space, a choice of closed specialisations
varies continuously if the closure of the image has enough closed points. -/
theorem continuous_closed_specializations [SequentialSpace T] (hs : SeparatesClosedPoints X)
    {f r : T → X} (hf : Continuous f)
    (pts : ∀ x ∈ closure (range f), ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hr : ∀ t, IsClosed ({r t} : Set X) ∧ f t ⤳ r t) : Continuous r := by
  refine SeqContinuous.continuous ?_
  intro u t ht
  have hft := (hf.tendsto _).comp ht
  have hlim := (hr t).2
  refine tendsto_nhds.mpr fun V hv hm ↦ ?_
  let D := range (r ∘ u) \ V
  have hsub : D ⊆ closure (range f) := by
    rintro _ ⟨⟨n, rfl⟩, -⟩
    exact (hr (u n)).2.mem_closed isClosed_closure (subset_closure (mem_range_self _))
  have hcd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨y, hy, hxy⟩ := pts x (closure_minimal hsub isClosed_closure hx.clusterPt.mem_closure)
    by_cases he : y = r t
    · subst y
      obtain ⟨z, ⟨hz, hzd⟩, -⟩ := accPt_iff_nhds.mp hx _ (hv.mem_nhds (hxy.mem_open hv hm))
      exact hzd.2 hz
    obtain ⟨U, W, ho, hw, hyu, htw, hd⟩ := hs.pair hy (hr t).1 he
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hft (hw.mem_nhds (hlim.mem_open hw (htw rfl))))
    let B := ⋃ n ∈ Finset.range k, ({r (u n)} : Set X) \ {x}
    have hb : IsClosed B := by
      refine isClosed_biUnion_finset fun n _ ↦ ?_
      by_cases e : r (u n) = x
      · simp [e]
      rw [sdiff_eq_left.mpr (disjoint_singleton.mpr e)]
      exact (hr _).1
    have hxb : x ∉ B := by simp [B]
    obtain ⟨z, ⟨⟨hzu, hzb⟩, ⟨n, rfl⟩, -⟩, hne⟩ := accPt_iff_nhds.mp hx _
      ((ho.sdiff hb).mem_nhds ⟨hxy.mem_open ho (hyu rfl), hxb⟩)
    rcases lt_or_ge n k with hnk | hnk
    · exact hzb (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hnk, rfl, hne⟩)
    exact disjoint_left.mp hd ((hr (u n)).2.mem_open ho hzu) (hk n hnk)
  obtain ⟨U, W, ho, hw, hu, hd, hdis⟩ :=
    hs (r t) D (hr t).1 hcd.1 hcd.2 (fun h ↦ h.2 hm)
  refine mem_of_superset (hft (ho.mem_nhds (hlim.mem_open ho (hu rfl)))) fun n hn ↦ ?_
  by_contra h
  exact disjoint_left.mp hdis hn
    ((hr (u n)).2.mem_open hw (hd ⟨mem_range_self n, h⟩))

/-- In the presence of closed specialisations and the separation condition,
the image of a compact sequential space has compact closure. -/
theorem compact_closure_of_sequential [CompactSpace T] [SequentialSpace T]
    (hs : SeparatesClosedPoints X) {f : T → X} (hf : Continuous f)
    (pts : ∀ x ∈ closure (range f), ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y) :
    IsCompact (closure (range f)) := by
  choose r hr using fun t : T ↦ pts (f t) (subset_closure (mem_range_self _))
  have hk := isCompact_range (continuous_closed_specializations hs hf pts hr)
  refine (IsCompact.saturation hk).of_isClosed_subset isClosed_closure fun x hx ↦ ?_
  obtain ⟨y, hy, hxy⟩ := pts x hx
  apply mem_saturation_iff.mpr
  refine ⟨y, ?_, hxy.mem_closure⟩
  by_contra hn
  have hsep : SeparatedNhds {y} (range r) := by
    rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_right]
    rintro _ ⟨t, rfl⟩
    have hne : y ≠ r t := fun e ↦ hn ⟨t, e.symm⟩
    simpa only [nhdsSet_singleton] using (hs.pair hy (hr t).1 hne).disjoint_nhdsSet
  obtain ⟨U, V, hu, hv, hyu, hv', hd⟩ := hsep
  obtain ⟨_, h, t, rfl⟩ := mem_closure_iff.mp hx U hu (hxy.mem_open hu (hyu rfl))
  exact disjoint_left.mp hd h ((hr t).2.mem_open hv (hv' (mem_range_self t)))

variable [T0Space X] [AbelianHomeomorphismGroup X] [LocallyConnectedSpace X]
  [FinitelyManyOrbitsSpace X] [NowhereLocallyCompactSpace X] [PathPreconnectedSpace X]

/-- A moving cut point would give an open interval covered densely by
the image of a crossing path. The restricted path has compact image closure. -/
theorem fixes_cut (hs : SeparatesClosedPoints X)
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (g : X ≃ₜ X) : g p = p := by
  by_contra hg
  obtain ⟨b, D, ho, hd, fin, dense⟩ := exists_interval hp hg
  obtain ⟨f⟩ := PathPreconnectedSpace.joined p b
  let T := f ⁻¹' closure D
  have : CompactSpace T := isCompact_iff_compactSpace.mp
    (isClosed_closure.preimage f.continuous).isCompact
  let a := fun t : T ↦ f t.val
  have hsub : closure (range a) ⊆ closure D :=
    closure_minimal (range_subset_iff.mpr fun t ↦ t.property) isClosed_closure
  have hk : IsCompact (closure (range a)) := by
    refine compact_closure_of_sequential hs (f.continuous.comp continuous_subtypeVal) ?_
    intro x hx
    obtain ⟨y, hy, hc⟩ := closedPoint_of_compact_closure_singleton x
      (fin x (hsub hx)).isCompact
    exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩
  refine not_compact_open ho hd hk (dense.trans (closure_mono ?_))
  rintro x ⟨hx, -, hcross⟩
  obtain ⟨t, ht⟩ := hcross (range f) (isPreconnected_range f.continuous)
    ⟨0, f.source⟩ ⟨1, f.target⟩
  exact ⟨⟨t, (show f t ∈ closure D from ht.symm ▸ subset_closure hx)⟩, ht⟩

variable [HasCutPoint X]

/-- In the pseudonormal case every cut point is a common fixed point. -/
theorem fixedPoint_of_pseudonormal [PseudonormalSpace X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact ⟨fun g ↦ ⟨p, fixes_cut separates_of_pseudonormal hp g⟩⟩

/-- In the collectionwise Hausdorff case every cut point is a common fixed point. -/
theorem fixedPoint_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact ⟨fun g ↦ ⟨p, fixes_cut separates_of_collectionwiseHausdorff hp g⟩⟩

end TopologyByExample.OrbitIntervals
