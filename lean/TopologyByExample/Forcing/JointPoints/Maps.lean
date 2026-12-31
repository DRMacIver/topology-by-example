/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Model
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Enlarging an open set in the ideal

Our auxiliary functions take a finite set of coordinates and a member of the
ideal open on those coordinates. They enlarge the given open set, keeping it in
the ideal and open on the same coordinates. A bounded specification with
solutions in the whole model yields such a function in the elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ F G v f x : ZFSet.{u}} {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem b_triple (ha : BTerm K a) (hb : BTerm K b) (hc : BTerm K c) (hd : BTerm K d) :
    BDef K fun ρ ↦ ZFSet.pair (ZFSet.pair (a ρ) (b ρ)) (c ρ) ∈ d ρ :=
  BDef.atom (B := fun a b c d ↦ ZFSet.pair (ZFSet.pair a b) c ∈ d)
    rnd_pureDelta0_pairPairMem (fun _ _ _ _ _ ↦ Iff.rfl) ha hb hc hd

/-- A bounded formulation of openness with specified finite support. -/
def OpenAt (V : Set ZFSet.{u}) [TransitiveModel V] (I v F : ZFSet.{u}) :=
  ∃ O ∈ ZFSet.sUnion (ZFSet.sUnion (topologies V I)), ZFSet.pair v O ∈ topologies V I ∧ F ∈ O

theorem openAt_iff (hI : I ∈ V) (hv : v ∈ finSubsetsIn V I) :
    OpenAt V I v F ↔ F ∈ opens V I v := by
  constructor
  · rintro ⟨O, -, h, hf⟩
    exact (mem_topologies hI).mp h |>.2 ▸ hf
  · intro hf
    have h := (mem_topologies hI).mpr (And.intro hv (Eq.refl (opens V I v)))
    exact ⟨_, ZFSet.mem_sUnion.mpr
      ⟨_, ZFSet.mem_sUnion.mpr ⟨_, h, ZFSet.mem_pair.mpr (.inr rfl)⟩,
        ZFSet.mem_pair.mpr (.inr rfl)⟩, h, hf⟩

theorem def_openAt (hI : I ∈ V) : Definable2 V (OpenAt V I) := by
  have ht := topologies_mem hI
  unfold OpenAt
  zfdef

theorem Context.b_openAt (M : Context V I J θ K) (ha : BTerm K a) (hb : BTerm K b) :
    BDef K fun ρ ↦ OpenAt V I (a ρ) (b ρ) :=
  .bex (.const (M.sUnion_mem (M.sUnion_mem M.topology)))
    (.and (.pairMem ha.shift (.var M.nonempty 0) (.const M.topology))
      (.mem hb.shift (.var M.nonempty 0)))

/-- The value of an auxiliary function at a finite support and an open set. -/
def value (f v F : ZFSet.{u}) := apply f (ZFSet.pair v F)

/-- The function increases a member of the ideal without enlarging the support. -/
structure Enlarges (V : Set ZFSet.{u}) [TransitiveModel V] (I J f : ZFSet.{u}) : Prop where
  /-- The graph belongs to the ambient function space. -/
  mem : f ∈ maps V I J
  /-- Each valid argument is enlarged within its topology. -/
  grows : ∀ {v F}, v ∈ finSubsetsIn V I → F ∈ J → F ∈ opens V I v →
    value f v F ∈ opens V I v ∧ F ⊆ value f v F

namespace Enlarges

variable (hf : Enlarges V I J f)
include hf

theorem func (hI : I ∈ V) (hj : J ∈ V) : ZFSet.IsFunc (ZFSet.prod (finSubsetsIn V I) J) J f :=
  ((mem_funsIn (prod_mem (finSubsetsIn_mem hI) hj) hj).mp hf.mem).2

theorem small (hI : I ∈ V) (hj : J ∈ V) (hv : v ∈ finSubsetsIn V I) (hF : F ∈ J) :
    value f v F ∈ J :=
  apply_mem_codomain (hf.func hI hj) (ZFSet.pair_mem_prod.mpr ⟨hv, hF⟩)

theorem entry (hI : I ∈ V) (hj : J ∈ V) (hv : v ∈ finSubsetsIn V I) (hF : F ∈ J) :
    ZFSet.pair (ZFSet.pair v F) (value f v F) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc (hf.func hI hj)) ((dom_eq_of_isFunc (hf.func hI hj)).symm ▸
    ZFSet.pair_mem_prod.mpr ⟨hv, hF⟩)

theorem at_model (M : Context V I J θ K) (hfk : f ∈ K) (hv : v ∈ finSubsetsIn V I)
    (hvk : v ∈ K) (hF : F ∈ J) (hFk : F ∈ K) : value f v F ∈ K := by
  have hi := M.trans M.indices
  have hj := M.trans M.ideal
  exact apply_model M.toModel hfk M.ideal (M.pair hvk hFk) (hf.entry hi hj hv hF)
    (hf.small hi hj hv hF) (isFunction_of_isFunc (hf.func hi hj))

end Enlarges

/-- Solve a bounded specification simultaneously for all the arguments of an
auxiliary function. The specification need only apply on valid arguments. -/
theorem Context.choose_map (M : Context V I J θ K) (H : Ideal V I J)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : BDef K fun ρ ↦ R (ρ 2) (ρ 1) (ρ 0))
    (ht : ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v →
      ∃ G ∈ J, G ∈ opens V I v ∧ F ⊆ G ∧ R v F G) :
    ∃ f ∈ K, Enlarges V I J f ∧ ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v →
      R v F (value f v F) := by
  let Good (f : ZFSet.{u}) := ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, OpenAt V I v F →
    ∃ G ∈ J, ZFSet.pair (ZFSet.pair v F) G ∈ f ∧ OpenAt V I v G ∧ (∀ x ∈ F, x ∈ G) ∧ R v F G
  have hne := M.nonempty
  have hb : BDef K fun ρ ↦ Good (ρ 0) :=
    .ball (.const M.finite) (.ball (.const M.ideal)
      (.imp (M.b_openAt (.var hne 1) (.var hne 0)) (.bex (.const M.ideal)
        (.and (b_triple (.var hne 2) (.var hne 1) (.var hne 0) (.var hne 3))
          (.and (M.b_openAt (.var hne 2) (.var hne 0))
            (.and (.ball (.var hne 1) (.mem (.var hne 0) (.var hne 1))) hd))))))
  have hi := H.mem
  have hj := H.memJ
  have hv := finSubsetsIn_mem hi
  have he : ∃ f ∈ maps V I J, Good f := by
    have hR : Definable3 V (fun G F v ↦ R v F G) := def_of_bdef M.toModel hd
    have ho := def_openAt hi
    let P (z G : ZFSet.{u}) := ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, z = ZFSet.pair v F →
      OpenAt V I v F → OpenAt V I v G ∧ F ⊆ G ∧ R v F G
    have hp : Definable2 V P := by zfdef [ho, hR]
    obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (prod_mem hv hj) hj hp fun z hz ↦ by
      obtain ⟨v, hv, F, hF, rfl⟩ := ZFSet.mem_prod.mp hz
      by_cases ho : F ∈ opens V I v
      · obtain ⟨G, hg, h, hs, hr⟩ := ht v hv F hF ho
        refine ⟨G, hg, fun w _ W _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨(openAt_iff hi hv).mpr h, hs, hr⟩
      · refine ⟨F, hF, fun w _ W _ he h ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (ho ((openAt_iff hi hv).mp h)).elim
    refine ⟨_, (mem_funsIn (prod_mem hv hj) hj).mpr ⟨hf, hff⟩, fun v hv F hF h ↦ ?_⟩
    have hz := ZFSet.pair_mem_prod.mpr ⟨hv, hF⟩
    obtain ⟨ho, hs, hr⟩ := he _ hz v hv F hF rfl h
    exact ⟨_, apply_mem_codomain hff hz, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hz), ho, fun _ h ↦ hs h, hr⟩
  obtain ⟨f, hfk, hf, h⟩ := witness M.toModel M.functions hb he
  have hff := ((mem_funsIn (prod_mem hv hj) hj).mp hf).2
  have h' {v F} (hv : v ∈ finSubsetsIn V I) (hF : F ∈ J) (ho : F ∈ opens V I v) :
      value f v F ∈ opens V I v ∧ F ⊆ value f v F ∧ R v F (value f v F) := by
    obtain ⟨G, -, he, ho, hs, hr⟩ := h v hv F hF ((openAt_iff hi hv).mpr ho)
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) he
    exact ⟨(openAt_iff hi hv).mp ho, fun _ h ↦ hs _ h, hr⟩
  exact ⟨f, hfk, ⟨hf, fun {_ _} hv hF ho ↦ ⟨(h' hv hF ho).1, (h' hv hF ho).2.1⟩⟩,
    fun _ hv _ hF ho ↦ (h' hv hF ho).2.2⟩

end TopologyByExample.Forcing.CompactPoints.Joint
