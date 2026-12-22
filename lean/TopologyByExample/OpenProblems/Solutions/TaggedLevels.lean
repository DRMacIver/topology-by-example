/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.SignSphereHomotopy
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.ArcPathTools

/-!
# Injective paths in a space with a countable dispersion set

Over a finite space take a real height and four tags. Every nonzero level is
relatively discrete. Heights outside the central level of a neighbourhood
carry all four tags. A path with strictly monotone height therefore lifts
with any choice of tags. Two such paths with disjoint interior tags suffice
to connect points injectively in small neighbourhoods and globally.

The zero section is a retract. Apply the construction to the finite sign
sphere and its antipodal quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TaggedLevels

private abbrev Tag := Bool × Bool

private structure Level (X : Type) where
  base : X
  ht : ℝ
  tag : Tag

variable {X : Type} [TopologicalSpace X]

private def box (x : Level X) (A : Set X) (W : Set ℝ) : Set (Level X) :=
  {y | y.base ∈ A ∧ y.ht ∈ W ∧ (y.ht = x.ht → x.ht ≠ 0 → y = x)}

private instance : TopologicalSpace (Level X) where
  IsOpen U := ∀ x ∈ U, ∃ A W, IsOpen A ∧ IsOpen W ∧ x.base ∈ A ∧ x.ht ∈ W ∧ box x A W ⊆ U
  isOpen_univ x _ := ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, subset_univ _⟩
  isOpen_inter U V hu hv x h := by
    obtain ⟨A, W, ha, hw, hx, hy, hs⟩ := hu x h.1
    obtain ⟨B, D, hb, hd, hx', hy', hs'⟩ := hv x h.2
    exact ⟨A ∩ B, W ∩ D, ha.inter hb, hw.inter hd, ⟨hx, hx'⟩, ⟨hy, hy'⟩,
      fun y h ↦ ⟨hs ⟨h.1.1, h.2.1.1, h.2.2⟩, hs' ⟨h.1.2, h.2.1.2, h.2.2⟩⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hU, hxu⟩ := hx
    obtain ⟨A, W, ha, hw, hxa, hxw, hs⟩ := h U hU x hxu
    exact ⟨A, W, ha, hw, hxa, hxw, hs.trans (subset_sUnion_of_mem hU)⟩

private theorem openBox (x : Level X) {A : Set X} {W : Set ℝ} (ha : IsOpen A)
    (hw : IsOpen W) : IsOpen (box x A W) := by
  intro y hy
  by_cases he : y.ht = x.ht
  · exact ⟨A, W, ha, hw, hy.1, hy.2.1, fun z hz ↦ ⟨hz.1, hz.2.1, fun hz' hne ↦
      (hz.2.2 (hz'.trans he.symm) (he ▸ hne)).trans (hy.2.2 he hne)⟩⟩
  · exact ⟨A, W \ {x.ht}, ha, hw.sdiff isClosed_singleton, hy.1, ⟨hy.2.1, he⟩,
      fun z hz ↦ ⟨hz.1, hz.2.1.1, fun e ↦ (hz.2.1.2 e).elim⟩⟩

private def projection : C(Level X, X) :=
  ⟨Level.base, continuous_def.mpr fun U hu _ hx ↦
    ⟨U, univ, hu, isOpen_univ, hx, trivial, fun _ h ↦ h.1⟩⟩

private def zero : C(X, Level X) := by
  refine ⟨fun x ↦ ⟨x, 0, (false, false)⟩, continuous_def.mpr fun U hu ↦ ?_⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨A, W, ha, _, hxa, hxw, hs⟩ := hu ⟨x, 0, (false, false)⟩ hx
  exact mem_of_superset (ha.mem_nhds hxa) fun y hy ↦
    hs ⟨hy, hxw, fun _ h ↦ (h rfl).elim⟩

private theorem dispersion [Countable X] : HasCountableDispersionSet (Level X) := by
  let D := range (fun z : X × ℚ × Tag ↦ (⟨z.1, z.2.1, z.2.2⟩ : Level X))
  refine ⟨D, countable_range _, ?_⟩
  intro S hs hc
  have hht : Continuous (Level.ht : Level X → ℝ) := continuous_def.mpr fun U hu x hx ↦
    ⟨univ, U, isOpen_univ, hu, trivial, hx, fun _ h ↦ h.2.1⟩
  have hle (x : Level X) (hx : x ∈ S) (y : Level X) (hy : y ∈ S) : x.ht ≤ y.ht := by
    by_contra! h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    obtain ⟨z, hz, he⟩ := (hc.image Level.ht hht.continuousOn).ordConnected.out
      (mem_image_of_mem _ hy) (mem_image_of_mem _ hx) ⟨hq.le, hq'.le⟩
    exact hs hz ⟨(z.base, q, z.tag), by simp [← he]⟩
  intro x hx y hy
  have h0 : x.ht ≠ 0 := fun e ↦ hs hx ⟨(x.base, 0, x.tag), by simp [← e]⟩
  have he (z : Level X) (hz : z ∈ S) : z.ht = x.ht :=
    le_antisymm (hle _ hz _ hx) (hle _ hx _ hz)
  have ho : IsOpen ({x}ᶜ : Set (Level X)) := by
    intro z hz
    by_cases h : z.ht = x.ht
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun w hw h' ↦
        hz ((hw.2.2 ((congrArg Level.ht (mem_singleton_iff.mp h')).trans h.symm)
          (h.trans_ne h0)).symm.trans (mem_singleton_iff.mp h'))⟩
    · exact ⟨univ, {x.ht}ᶜ, isOpen_univ, isOpen_compl_singleton, trivial, h, fun w hw h' ↦
        hw.2.1 (congrArg Level.ht (mem_singleton_iff.mp h'))⟩
  by_contra hxy
  obtain ⟨z, hz, hz', hn⟩ := hc _ _ (openBox x isOpen_univ isOpen_univ) ho
    (fun z _ ↦ by
      by_cases e : z = x
      · exact Or.inl ⟨trivial, trivial, fun _ _ ↦ e⟩
      · exact Or.inr e)
    ⟨x, hx, trivial, trivial, fun _ _ ↦ rfl⟩ ⟨y, hy, Ne.symm hxy⟩
  exact hn (hz'.2.2 (he z hz) h0)

private theorem leg {o : Level X} {A : Set X} {W : Set ℝ} (ha : IsPathConnected A)
    (hw : Convex ℝ W) (x y : box o A W) (h : x.val.ht ≠ y.val.ht)
    (hc : x.val.ht = o.ht ∨ y.val.ht = o.ht) (b : Tag) :
    ∃ p : Path x y, Function.Injective p ∧
      ∀ t, t ≠ 0 → t ≠ 1 → (p t).val.tag = b := by
  obtain ⟨p, hp⟩ := ha.joinedIn _ x.property.1 _ y.property.1
  let q := Path.segment x.val.ht y.val.ht
  have hq : Function.Injective q := Path.segment_injective_of_ne h
  let f : I → Level X := fun t ↦ ⟨p t, q t,
    if t = 0 then x.val.tag else if t = 1 then y.val.tag else b⟩
  have fx : f 0 = x.val := by simp [f, q]
  have fy : f 1 = y.val := by simp [f, q]
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hu
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨B, V, hb, hv, htb, htv, hs⟩ := hu (f t) ht
    refine mem_of_superset ((hb.preimage p.continuous).inter
      (hv.preimage q.continuous) |>.mem_nhds ⟨htb, htv⟩) ?_
    exact fun s h' ↦ hs ⟨h'.1, h'.2, fun e _ ↦ congrArg f (hq e)⟩
  have hf' (t : I) : f t ∈ box o A W := by
    have hmem : q t ∈ W := hw.segment_subset x.property.2.1 y.property.2.1
      (by rw [← Path.range_segment]; exact mem_range_self t)
    refine ⟨hp t, hmem, fun e h0 ↦ ?_⟩
    rcases hc with hx | hy
    · have et : t = 0 := hq (e.trans (hx.symm.trans q.source.symm))
      exact (congrArg f et).trans (fx.trans (x.property.2.2 hx h0))
    · have et : t = 1 := hq (e.trans (hy.symm.trans q.target.symm))
      exact (congrArg f et).trans (fy.trans (y.property.2.2 hy h0))
  refine ⟨⟨⟨fun t ↦ ⟨f t, hf' t⟩, hf.subtype_mk hf'⟩,
    Subtype.ext fx, Subtype.ext fy⟩, ?_, ?_⟩
  · exact fun _ _ e ↦ hq (congrArg (fun z : box o A W ↦ z.val.ht) e)
  · intro t ht ht'
    change (f t).tag = b
    simp [f, ht, ht']

private theorem boxPaths {o : Level X} {A : Set X} {W : Set ℝ} (ha : IsPathConnected A)
    (hw : Convex ℝ W) (ho : IsOpen W) (hA : o.base ∈ A) (hW : o.ht ∈ W) :
    InjectivelyPathConnectedSpace (box o A W) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have join (z : box o A W) (hx : x.val.ht ≠ z.val.ht) (hy : y.val.ht ≠ z.val.ht)
      (hxc : x.val.ht = o.ht ∨ z.val.ht = o.ht) (hyc : z.val.ht = o.ht ∨ y.val.ht = o.ht) :
      ∃ p : Path x y, Function.Injective p := by
    obtain ⟨p, hp, hpt⟩ := leg ha hw x z hx hxc (!y.val.tag.1, false)
    obtain ⟨q, hq, hqt⟩ := leg ha hw z y (Ne.symm hy) hyc (!x.val.tag.1, true)
    refine ⟨p.trans q, injective_path_trans p q hp hq ?_⟩
    intro s t e
    by_cases hs : s = 1
    · exact ⟨hs, hq (e.symm.trans (by rw [hs, p.target, q.source]))⟩
    by_cases ht : t = 0
    · exact ⟨hp (e.trans (by rw [ht, p.target, q.source])), ht⟩
    exfalso
    by_cases hs' : s = 0
    · rw [hs', p.source] at e
      have ht' : t ≠ 1 := fun he ↦ hxy (e.trans (by rw [he, q.target]))
      have eq := hqt t ht ht'
      rw [← e] at eq
      simpa using congrArg Prod.fst eq
    have eq := hpt s hs' hs
    rw [e] at eq
    by_cases ht' : t = 1
    · rw [ht', q.target] at eq
      simpa using congrArg Prod.fst eq
    rw [hqt t ht ht'] at eq
    exact Bool.false_ne_true (congrArg Prod.snd eq).symm
  by_cases hx : x.val.ht = o.ht
  · by_cases hy : y.val.ht = o.ht
    · obtain ⟨r, hr, hr'⟩ := (infinite_of_mem_nhds _ (ho.mem_nhds hW)).nontrivial.exists_ne o.ht
      let z : box o A W := ⟨⟨o.base, r, (false, false)⟩, hA, hr, fun e ↦ (hr' e).elim⟩
      exact join z (hx.trans_ne hr'.symm) (hy.trans_ne hr'.symm) (.inl hx) (.inr hy)
    obtain ⟨p, hp, _⟩ := leg ha hw x y (hx.trans_ne (Ne.symm hy)) (.inl hx) (false, false)
    exact ⟨p, hp⟩
  by_cases hy : y.val.ht = o.ht
  · obtain ⟨p, hp, _⟩ := leg ha hw x y (Ne.symm (hy.trans_ne (Ne.symm hx))) (.inr hy) (false, false)
    exact ⟨p, hp⟩
  exact join ⟨o, hA, hW, fun _ _ ↦ rfl⟩ hx hy (.inr rfl) (.inl rfl)

private theorem localPaths [LocallyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace (Level X) := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨A, W, ha, hw, hxa, hxw, hs⟩ := hu x hx
  obtain ⟨B, ⟨hb, hxb, hc⟩, hba⟩ := (isOpen_isPathConnected_basis _).mem_iff.mp (ha.mem_nhds hxa)
  obtain ⟨a, b, hxab, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hw.mem_nhds hxw)
  exact ⟨_, openBox x hb isOpen_Ioo, ⟨hxb, hxab, fun _ _ ↦ rfl⟩,
    fun y hy ↦ hs ⟨hba hy.1, hab hy.2.1, hy.2.2⟩,
    boxPaths hc (convex_Ioo a b) isOpen_Ioo hxb hxab⟩

private theorem globalPaths [PathConnectedSpace X] : InjectivelyPathConnectedSpace (Level X) := by
  let o : Level X := ⟨Classical.arbitrary _, 0, (false, false)⟩
  have h : box o univ univ = univ := eq_univ_of_forall fun _ ↦
    ⟨trivial, trivial, fun _ h ↦ (h rfl).elim⟩
  have hp := boxPaths (o := o) isPathConnected_univ (convex_univ : Convex ℝ (univ : Set ℝ))
    isOpen_univ trivial trivial
  rw [h] at hp
  exact injectivelyPathConnectedSpace_of_homeomorph (Homeomorph.Set.univ _) hp

open SignTriples

private theorem sheet : ¬AsphericalSpace (Level Sheet) :=
  fun _ ↦ not_aspherical (asphericalSpace_of_retract zero projection (fun _ ↦ rfl))

/-- TBE-OP-11476, by a retract onto the sign sphere. -/
public theorem op11476 : FrontierMined.RankedTriple0884 :=
  ⟨Level Sheet, inferInstance, sheet, dispersion, localPaths⟩

/-- TBE-OP-11362, by the same space with its global injective paths. -/
public theorem op11362 : FrontierMined.RankedTriple0496 := by
  have := SignTriples.simplyConnected
  exact ⟨Level Sheet, inferInstance, sheet, dispersion, globalPaths⟩

/-- TBE-OP-11318, by a retract onto the antipodal sign quotient. -/
public theorem op11318 : FrontierMined.RankedTriple0261 := by
  have := SignTriples.finite
  exact ⟨Level Space, inferInstance, dispersion, localPaths, fun h ↦
    not_torsionFreeHomology (torsionFreeHomology_of_retract zero projection (fun _ ↦ rfl) h)⟩

end TopologyByExample.OpenProblems.Resolved.TaggedLevels
