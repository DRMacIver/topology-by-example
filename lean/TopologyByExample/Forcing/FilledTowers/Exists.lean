/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Meaning
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Existence of the iteration with tower forcings at some stages

The order of the tower forcing at each stage is defined by one formula from the generic filter, so
there is a finite support iteration with these orders at the stages which are not successors, where
the successor stages are used for all other iterands of a given kind. If the permutation of a stage
keeps some promises in a generic extension, then a condition in the generic filter forces this.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting Tower

variable {D : Code.{u}} {N : CTM.{u}}

/-- The normal conditions form a set of the ground model. -/
private theorem exists_normal_set (ok : D.Ok N.carrier) (B : Book N) :
    ∃ Q ∈ N.carrier, ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
  obtain ⟨P, hP, h⟩ := definable_normal ok B.index_top 0
  refine ⟨ZFSet.sep P (fsDomain N.carrier (aleph2In N.carrier)),
    sep_mem_of_definable hP (fsDomain_mem aleph2In_mem), fun p hp ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hp, h p hp]
  exact ⟨fun ⟨n, _, L, h⟩ ↦ ⟨n, L, h⟩, fun ⟨n, L, h⟩ ↦ ⟨n, n.zero_le, L, h⟩⟩

private theorem holds {B : Book N} (ok : D.Ok N.carrier) {α Q G : ZFSet.{u}} (hα : B.Index α)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K)
    (hQ : ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p)
    (hG : ∀ x, x ∈ G ↔ x ∈ K) : Holds (N.extend _ hK).carrier D K G Q := by
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hd {p : ZFSet.{u}} (hp : p ∈ K) : p ∈ fsDomain N.carrier α := hK.subset hp
  exact ⟨hG, fun p hp ↦ (cond_spec hα (hd hp)).1,
    fun p hp ↦ hs ((mem_fsDomain (B.index_mem hα)).mp (hd hp)).1,
    fun p hp ↦ hQ p (Book.domain_mono B.index_top hα (B.index_subset hα) (hd hp)),
    hs ok.X_mem, ok.sub⟩

/-- Some finite support iteration uses the tower forcing at each stage which is not a successor.
At the successor stages it uses only names with the definable property `A`, and each name with this
property at all late stages is used cofinally often. -/
theorem exists_book (ok : D.Ok N.carrier) (hT : D.T = limitStages N.carrier)
    (hGCH : GCHIn N.carrier) {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 N.carrier fun α l F ↦
      α ∈ aleph2In N.carrier ∧ F ∈ fsNicePreorders N.carrier ∧ A α l F) :
    ∃ B : Book N, IsTower D B ∧
      (∀ β ∈ aleph2In N.carrier, β ∉ D.T → B.Good β →
        A β (fsIterLe N.carrier B.f β) (apply B.f β)) ∧
      ∀ F ∈ fsNicePreorders N.carrier, ∀ α₀ ∈ aleph2In N.carrier,
        (∀ α ∈ aleph2In N.carrier, α₀ ∈ α → A α (fsIterLe N.carrier B.f α) F) →
        ∃ α ∈ aleph2In N.carrier, α₀ ∈ α ∧ α ∉ D.T ∧ apply B.f α = F := by
  have hpr {β a : ZFSet.{u}} (hβ : β ∈ aleph2In N.carrier) (ha : a ∈ aleph1In N.carrier) :
      ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν := fun x hx ↦
    let ⟨ζ, _, ν, h, _⟩ := ok.name _ (ok.prom β hβ a ha).1 x hx
    ⟨ζ, ν, h⟩
  have hnice : (∅ : ZFSet.{u}) ∈ N.carrier := empty_mem _
  obtain ⟨P, hP, hPn⟩ : ∃ Q ∈ N.carrier, ∀ B : Book N,
      ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
    by_cases h : Nonempty (Book N)
    · obtain ⟨Q, hQ, h'⟩ := exists_normal_set ok h.some
      exact ⟨Q, hQ, fun _ ↦ h'⟩
    · exact ⟨∅, hnice, fun B ↦ (h ⟨B⟩).elim⟩
  let c := ZFSet.pair D.S (ZFSet.pair D.E (ZFSet.pair P (ZFSet.pair ZFSet.omega D.T)))
  have hc : c ∈ N.carrier :=
    pair_mem ok.S_mem (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem)))
  have key (B : Book N) (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :
      OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
        (aleph1In N.carrier) (ZFSet.pair α c) ↔ ∀ a ∈ aleph1In N.carrier,
          ∀ b ∈ aleph1In N.carrier, ZFSet.pair a b ∈ R ↔ Rel D K α a b := by
    have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    constructor
    · rintro ⟨β, -, S, -, E, -, Q, -, o, -, W, -, x, -, y, -, z, -, v, -,
        ⟨h1, h2, h3, h4, h6⟩, h5⟩ a ha b hb
      subst h6 h4 h3 h2
      simp only [c, ZFSet.pair_inj] at h1
      obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := h1
      exact (h5 a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb))
    · intro h'
      refine ⟨α, hs (trans aleph2In_mem hα), D.S, hs ok.S_mem, D.E, hs ok.E_mem, P, hs hP,
        ZFSet.omega, hs omega_mem, D.T, hs ok.T_mem, c, hs hc, _,
        hs (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem))), _,
        hs (pair_mem hP (pair_mem omega_mem ok.T_mem)), _, hs (pair_mem omega_mem ok.T_mem),
        ⟨rfl, rfl, rfl, rfl, rfl⟩, fun a ha b hb ↦ ?_⟩
      exact (h' a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb)).symm
  obtain ⟨B, hB, hB1, hB2⟩ := exists_book' N hGCH orderF_def hc hA fun B α hα K hK ↦ by
    have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (N.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hO : aleph1In N.carrier ∈ (N.extend _ hK).carrier := hs aleph1In_mem
    have hf := (relF_def.{u}.reindex fun | 0 => 1 | 1 => 0 | n + 2 => n + 3).and
      (PureDelta0.isPair 1 0 2).toPureFormula
    have hd := PureFormula.toDefinable1 (M := (N.extend _ hK).carrier) hf.ex.ex
      [genericSet (B.poset (B.index_lt hα)) K, P, D.S, D.E, ZFSet.omega, D.T, α] (by
        simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
        exact ⟨hG, hs hP, hs ok.S_mem, hs ok.E_mem, hs omega_mem, hs ok.T_mem,
          hs (trans aleph2In_mem hα)⟩)
    refine ⟨_, sep_mem_of_definable hd (prod_mem hO hO), ZFSet.sep_subset, ?_⟩
    simp only [stageEnv, envCons_zero, envCons_succ]
    refine (key B α hα K hK (ZFSet.sep _ _)).mpr fun a ha b hb ↦ ?_
    refine ZFSet.mem_sep.trans ?_
    rw [ZFSet.pair_mem_prod, and_iff_right ⟨ha, hb⟩]
    constructor
    · rintro ⟨a', ha', b', hb', h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (relF_iff h (hpr hα ha) (hpr hα hb)).mp h1
    · intro h1
      exact ⟨a, trans hO ha, b, trans hO hb, (relF_iff h (hpr hα ha) (hpr hα hb)).mpr h1, rfl⟩
  refine ⟨B, fun α hα' hα K hK ↦ (key B α hα K hK _).mp ?_, hT ▸ hB1, hT ▸ hB2⟩
  have h := hB α (hT ▸ hα') hα K hK
  simpa only [stageEnv, envCons_zero, envCons_succ] using h

/-- If the permutation of a stage keeps some promises, a condition in the filter forces this. -/
theorem exists_forces_keeps {B : Book N} (ok : D.Ok N.carrier) {α β L : ZFSet.{u}}
    (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hβ : β ∈ N.carrier)
    (hL : L ∈ N.carrier) {k : ℕ} (h : Keeps D K β L k) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → Keeps D K' β L k := by
  obtain ⟨Q, hQ, hQn⟩ := exists_normal_set ok B
  have hk : zfNat.{u} k ∈ N.carrier := trans omega_mem (zfNat_mem_omega k)
  obtain ⟨E, -, h1, h2⟩ := exists_forcing_relation N (B.poset hα) (names := [])
    (consts := [Q, D.S, ZFSet.omega, L, zfNat k]) keepsF_def (singleton_mem hβ) (by simp) (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hQ, ok.S_mem, omega_mem, hL, hk⟩)
  have hm (K' : Set ZFSet.{u}) (hK' : IsGeneric (B.poset hα) K') :=
    keepsF_iff (β := β) (k := k)
      (holds (G := ZFSet.sep (· ∈ K') (B.poset hα).P) ok hα hK' hQn fun x ↦
        ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ hK'.subset h))
      (subset_genericExtension _ hK'.one_mem hL)
  have hz : β ∈ ({β} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨p, hp, hpE⟩ := (h2 K hK β hz).mp ((hm K hK).mpr h)
  exact ⟨p, hp, fun K' hK' hpK ↦ (hm K' hK').mp (((h1 p β).mp hpE).2.2 K' hK' hpK)⟩

end TopologyByExample.Forcing.MixedTower
