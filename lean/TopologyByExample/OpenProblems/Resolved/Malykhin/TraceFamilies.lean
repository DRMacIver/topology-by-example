/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Stationary

/-!
# Traces of families of reals at closed stages

An indicator attached to each nice real name records whether its value belongs
to the family in the final extension. A ground function numbers names for the
indicators. At stages closed under this function and the support test, separation
gives the trace of the family in the intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {A E : ZFSet.{u}} {Q R : Set ZFSet.{u} → Prop}

/-- A property of models holds at every countably bounded stage closed under
some ground model test. -/
@[expose] public def OnClosed (hG : IsGeneric (B.poset B.index_top) G)
    (Q : Set ZFSet.{u} → Prop) : Prop :=
  ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
    CountablyBounded M.carrier α → ClosedFor P α → Q (St hG (B.index_lt hα))

/-- Two properties true at closed stages hold simultaneously at closed stages. -/
public theorem OnClosed.and {hG : IsGeneric (B.poset B.index_top) G}
    (hq : OnClosed hG Q) (hr : OnClosed hG R) : OnClosed hG fun V ↦ Q V ∧ R V := by
  obtain ⟨P, hp, hq⟩ := hq
  obtain ⟨P', hp', hr⟩ := hr
  exact ⟨_, hp.and hp', fun α hα hb hc ↦
    ⟨hq α hα hb (hc.mono fun _ _ h ↦ h.1), hr α hα hb (hc.mono fun _ _ h ↦ h.2)⟩⟩

variable (hG : IsGeneric (B.poset B.index_top) G)

private theorem indicator_code (hE : RealNames M.carrier E) (hA : A ∈ St hG B.index_top)
    (hs : A ⊆ powersetIn (St hG B.index_top) ZFSet.omega) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f ∧
      ∀ i ∈ aleph2In M.carrier, ∅ ∈ realAt E (gs (G := G) B.index_top) (apply f i) ↔
        realAt E (gs (G := G) B.index_top) i ∈ A := by
  classical
  have hd := hE.definable (ground_subset hG B.index_top) (gs_mem hG B.index_top)
  have hw := omega_mem (M := St hG B.index_top)
  have h0 := empty_mem (St hG B.index_top)
  have h2 := ground_subset hG B.index_top (aleph2In_mem (M := M.carrier))
  let T (i : ZFSet.{u}) := ∃ Y ∈ A, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
    k ∈ Y ↔ i ∈ aleph2In M.carrier ∧ k ∈ realAt E (gs (G := G) B.index_top) i
  have ht : Definable1 (St hG B.index_top) T := by unfold T; zfdef [hd]
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 (powersetIn_mem hw)
    (P := fun i v ↦ ∅ ∈ v ↔ T i) (by zfdef [ht]) fun i _ ↦ by
      by_cases hi : T i
      · exact ⟨_, (mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩, iff_of_true ZFSet.omega_zero hi⟩
      · exact ⟨_, (mem_powersetIn hw).mpr ⟨h0, ZFSet.empty_subset _⟩,
          iff_of_false (ZFSet.notMem_empty _) hi⟩
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  refine ⟨f, hf, hff, fun i hi ↦ ?_⟩
  rw [hfs i hi, hus i hi]
  constructor
  · rintro ⟨Y, hy, he⟩
    have hys := ((mem_powersetIn hw).mp (hs hy)).2
    have hy' : Y = realAt E (gs (G := G) B.index_top) i := by
      ext k
      exact ⟨fun h ↦ ((he k (hys h)).mp h).2, fun h ↦ (he k (realAt_subset h)).mpr ⟨hi, h⟩⟩
    exact hy' ▸ hy
  · exact fun h ↦ ⟨_, h, fun _ _ ↦ (and_iff_right hi).symm⟩

/-- The members of a family that belong to the earlier extension form a set
in that extension. -/
public theorem onClosed_trace (hGCH : GCHIn M.carrier) (hA : A ∈ St hG B.index_top)
    (hs : A ⊆ powersetIn (St hG B.index_top) ZFSet.omega) :
    OnClosed hG fun V ↦ ∃ J ∈ V, J ⊆ A ∧ ∀ X ∈ V, X ∈ A → X ∈ J := by
  obtain ⟨E, hE⟩ := exists_realNames hGCH
  obtain ⟨f, hf, hff, hfs⟩ := indicator_code hG hE hA hs
  have ht := (hE.closureTest (gchIn_implies_chIn hGCH)).and
    (ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f)
      (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, pair_apply_mem_of_isFunc hff hi⟩)
  refine ⟨_, ht, fun α hα hb hc ↦ ?_⟩
  have hcl : ClosedFor (RealClosed M.carrier E) α := hc.mono fun _ _ h ↦ h.1
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hfc (i) (hi : i ∈ α) : apply f i ∈ α := by
    obtain ⟨γ, -, hiγ, -, h⟩ := hc i hi
    obtain ⟨j, hj, hij⟩ := h i hiγ
    exact (pair_mem_iff_eq_apply hff (hαs hi)).mp hij ▸ hj
  let V := St hG (B.index_lt hα)
  let s := gs (G := G) (B.index_lt hα)
  have hg := ground_subset hG (B.index_lt hα)
  have hd := hE.definable hg (gs_mem hG (B.index_lt hα))
  have hαV := hg (trans aleph2In_mem hα)
  have hfV := hg hf
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  have ht' : Definable1 V (fun X ↦ ∃ i ∈ α,
      (∀ k ∈ (ZFSet.omega : ZFSet.{u}), k ∈ X ↔ i ∈ aleph2In M.carrier ∧ k ∈ realAt E s i) ∧
      ∃ j ∈ α, ZFSet.pair i j ∈ f ∧ j ∈ aleph2In M.carrier ∧ ∅ ∈ realAt E s j) := by
    unfold V s
    zfdef [hd]
  have hind (i) (hi : i ∈ α) : ∅ ∈ realAt E s (apply f i) ↔ realAt E s i ∈ A := by
    unfold s
    rw [hE.realAt_stage hG hα hcl hi, hE.realAt_stage hG hα hcl (hfc i hi)]
    exact hfs i (hαs hi)
  refine ⟨_, sep_mem_of_definable ht' (powersetIn_mem hw), fun X hx ↦ ?_, fun X hx ha ↦ ?_⟩
  · obtain ⟨hX, i, hi, he, j, -, hij, -, hj⟩ := ZFSet.mem_sep.mp hx
    obtain rfl := (pair_mem_iff_eq_apply hff (hαs hi)).mp hij
    have hxs := ((mem_powersetIn hw).mp hX).2
    have heq : X = realAt E s i := by
      ext k
      exact ⟨fun h ↦ ((he k (hxs h)).mp h).2, fun h ↦ (he k (realAt_subset h)).mpr ⟨hαs hi, h⟩⟩
    exact heq.symm ▸ (hind i hi).mp hj
  · have hxs := ((mem_powersetIn (omega_mem (M := St hG B.index_top))).mp (hs ha)).2
    obtain ⟨i, hi, he⟩ := hE.exists_realAt_stage hG hα hb hcl hx hxs
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hx, hxs⟩, i, hi, ?_, _,
      hfc i hi, pair_apply_mem_of_isFunc hff (hαs hi), hαs (hfc i hi), ?_⟩
    · intro k _
      rw [and_iff_right (hαs hi)]
      exact he ▸ Iff.rfl
    · exact (hind i hi).mpr (he.symm ▸ ha)

end TopologyByExample.Forcing.Malykhin
