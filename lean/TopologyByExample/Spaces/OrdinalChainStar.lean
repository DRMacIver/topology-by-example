/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Well-ordered chains with their least points below a common point

For a well order `A`, take one copy of `Set.Iic a` for each `a : A`, and one further point,
the apex, lying above the least point of every copy and above nothing else. We use the
topology of upper sets.

The space is rigid when `A` is nontrivial: the apex is the only point with two incomparable
points below it, and a homeomorphism preserves the position of a point on its chain, hence
the length of the chain. It is contractible, because each chain contracts to its least point.
The greatest point of every chain with more than one point is isolated, so the space is not
weakly Lindelöf when `A` is uncountable. In that case it is also not countably metacompact, not
finite-dimensional and not quasi-sober, but it is always a coherent Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample

/-- The disjoint union of the initial segments `Set.Iic a` of a linear order, together with
one further point. -/
def OrdinalChainStar (A : Type) [LinearOrder A] := Option {p : A × A // p.2 ≤ p.1}

namespace OrdinalChainStar

variable {A : Type} [LinearOrder A]

/-- The common point above the least point of every chain. -/
def apex : OrdinalChainStar A := none

/-- The point in position `b` on the chain of length `a`. -/
def node (a b : A) (h : b ≤ a) : OrdinalChainStar A := some ⟨(a, b), h⟩

/-- Every point is the apex or lies on a chain. -/
@[elab_as_elim, cases_eliminator]
theorem cases {P : OrdinalChainStar A → Prop} (apex : P apex)
    (node : ∀ a b h, P (node a b h)) : ∀ x, P x
  | none => apex
  | some ⟨(a, b), h⟩ => node a b h

/-- Points of a chain are ordered by position, and the least ones lie below the apex. -/
def below : OrdinalChainStar A → OrdinalChainStar A → Prop
  | none, none => True
  | none, some _ => False
  | some p, none => ∀ c, p.val.2 ≤ c
  | some p, some q => p.val.1 = q.val.1 ∧ p.val.2 ≤ q.val.2

instance : PartialOrder (OrdinalChainStar A) where
  le := below
  le_refl x := by cases x <;> simp [below, apex, node]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below, apex, node] at h k ⊢
    · exact h
    · exact fun c ↦ h.2.trans (k c)
    · exact ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below, apex, node] at h k
    · rfl
    · obtain ⟨rfl, h⟩ := h
      cases h.antisymm k.2
      rfl

@[simp] theorem node_le_node {a b c d : A} (h : b ≤ a) (k : d ≤ c) :
    node a b h ≤ node c d k ↔ a = c ∧ b ≤ d := Iff.rfl

@[simp] theorem node_le_apex {a b : A} (h : b ≤ a) :
    node a b h ≤ apex ↔ ∀ c, b ≤ c := Iff.rfl

@[simp] theorem not_apex_le_node {a b : A} (h : b ≤ a) : ¬apex ≤ node a b h := id

@[simp] theorem node_inj {a b c d : A} (h : b ≤ a) (k : d ≤ c) :
    node a b h = node c d k ↔ a = c ∧ b = d :=
  (Option.some_inj.trans Subtype.ext_iff).trans Prod.ext_iff

theorem node_ne_apex {a b : A} (h : b ≤ a) : node a b h ≠ apex := Option.some_ne_none _

instance : TopologicalSpace (OrdinalChainStar A) := Topology.upperSet _
instance : Topology.IsUpperSet (OrdinalChainStar A) := ⟨rfl⟩

/-- The topology is an Alexandrov topology. -/
instance alexandrov : AlexandrovDiscrete (OrdinalChainStar A) := inferInstance

private theorem order (e : OrdinalChainStar A ≃ₜ OrdinalChainStar A) {x y} :
    e x ≤ e y ↔ x ≤ y := by
  rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
  exact e.isInducing.specializes_iff

variable [OrderBot A]

omit [OrderBot A] in
private theorem comparable_below_node {x y : OrdinalChainStar A} {a b : A} {h : b ≤ a}
    (hx : x ≤ node a b h) (hy : y ≤ node a b h) : x ≤ y ∨ y ≤ x := by
  cases x with
  | apex => exact (not_apex_le_node h hx).elim
  | node c d k =>
    cases y with
    | apex => exact (not_apex_le_node h hy).elim
    | node c' d' k' =>
      obtain ⟨rfl, -⟩ := hx
      obtain ⟨rfl, -⟩ := hy
      exact (le_total d d').imp (⟨rfl, ·⟩) (⟨rfl, ·⟩)

private theorem map_apex [Nontrivial A] (e : OrdinalChainStar A ≃ₜ OrdinalChainStar A) :
    e apex = apex := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne A
  have ha : e (node a ⊥ bot_le) ≤ e apex := (order e).2 fun _ ↦ bot_le
  have hb : e (node b ⊥ bot_le) ≤ e apex := (order e).2 fun _ ↦ bot_le
  generalize hz : e apex = z at ha hb
  cases z with
  | apex => rfl
  | node c d k =>
    rcases comparable_below_node ha hb with h | h
    · exact (hab ((order e).1 h).1).elim
    · exact (hab ((order e).1 h).1.symm).elim

private theorem map_node [Nontrivial A] (e : OrdinalChainStar A ≃ₜ OrdinalChainStar A)
    (a : A) : ∃ a', ∀ b h, ∃ c, ∃ k : c ≤ a', e (node a b h) = node a' c k := by
  have aux (b : A) (h : b ≤ a) : e (node a b h) ≠ apex := fun he ↦
    node_ne_apex h (e.injective (he.trans (map_apex e).symm))
  have h0 := aux ⊥ bot_le
  generalize hz : e (node a ⊥ bot_le) = z at h0
  cases z with
  | apex => exact (h0 rfl).elim
  | node a' d k =>
    refine ⟨a', fun b h ↦ ?_⟩
    have hle : e (node a ⊥ bot_le) ≤ e (node a b h) := (order e).2 ⟨rfl, bot_le⟩
    have hb := aux b h
    generalize e (node a b h) = w at hle hb
    cases w with
    | apex => exact (hb rfl).elim
    | node c d' k' =>
      rw [hz] at hle
      obtain ⟨rfl, -⟩ := hle
      exact ⟨d', k', rfl⟩

/-- A homeomorphism preserves positions on the chains. -/
private theorem map_position [Nontrivial A] [WellFoundedLT A] (b : A) :
    ∀ (e : OrdinalChainStar A ≃ₜ OrdinalChainStar A) (a : A) (h : b ≤ a),
      ∃ a', ∃ k : b ≤ a', e (node a b h) = node a' b k := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    -- No point in position `b` is sent to a lower position.
    have key (e : OrdinalChainStar A ≃ₜ OrdinalChainStar A) (a : A) (h : b ≤ a) :
        ∃ a' c, ∃ k : c ≤ a', b ≤ c ∧ e (node a b h) = node a' c k := by
      obtain ⟨a', ha'⟩ := map_node e a
      obtain ⟨c, k, hc⟩ := ha' b h
      refine ⟨a', c, k, le_of_not_gt fun hlt ↦ ?_, hc⟩
      obtain ⟨d, l, hd⟩ := ha' c (hlt.le.trans h)
      obtain ⟨a'', m, hm⟩ := ih c hlt e a (hlt.le.trans h)
      obtain ⟨rfl, rfl⟩ := (node_inj _ _).1 (hd.symm.trans hm)
      exact hlt.ne ((node_inj _ _).1 (e.injective (hd.trans hc.symm))).2
    intro e a h
    obtain ⟨a', c, k, hbc, hc⟩ := key e a h
    refine ⟨a', hbc.trans k, ?_⟩
    obtain ⟨a'', d, l, hbd, hd⟩ := key e.symm a' (hbc.trans k)
    have hle : e.symm (node a' b (hbc.trans k)) ≤ node a b h := by
      rw [← order e, e.apply_symm_apply, hc]
      exact ⟨rfl, hbc⟩
    rw [hd] at hle
    obtain ⟨rfl, hdb⟩ := hle
    obtain rfl := hbd.antisymm hdb
    exact (e.symm_apply_eq.1 hd).symm

/-- A nontrivial well order gives a rigid space. -/
instance rigid [Nontrivial A] [WellFoundedLT A] : RigidSpace (OrdinalChainStar A) where
  out e := by
    ext x
    change e x = x
    cases x with
    | apex => exact map_apex e
    | node a b h =>
      -- The greatest point of the chain determines its length.
      obtain ⟨a', k, ha⟩ := map_position a e a le_rfl
      obtain ⟨c, l, hc⟩ := map_position a' e.symm a' le_rfl
      have hca : c = a := by
        have hle : e.symm (node a' a k) ≤ e.symm (node a' a' le_rfl) :=
          (order e.symm).2 ⟨rfl, k⟩
        rw [← ha, e.symm_apply_apply, hc] at hle
        exact hle.1.symm
      subst hca
      obtain rfl := k.antisymm l
      obtain ⟨d, m, hd⟩ := map_position b e c h
      have hle : e (node c b h) ≤ e (node c c le_rfl) := (order e).2 ⟨rfl, h⟩
      rw [hd, ha] at hle
      obtain ⟨rfl, -⟩ := hle
      exact hd

/-- The map collapsing each chain to its least point. -/
private def collapse : OrdinalChainStar A → OrdinalChainStar A
  | none => apex
  | some p => node p.val.1 ⊥ bot_le

private theorem collapse_monotone : Monotone (collapse (A := A)) := by
  intro x y h
  cases x <;> cases y
  · exact le_rfl
  · exact (not_apex_le_node _ h).elim
  · exact fun _ ↦ bot_le
  · exact ⟨h.1, le_rfl⟩

/-- Contract every chain to its least point, and then everything to the apex. -/
instance contractible : ContractibleSpace (OrdinalChainStar A) := by
  let f : C(OrdinalChainStar A, OrdinalChainStar A) :=
    ⟨collapse, Topology.IsUpperSet.monotone_iff_continuous.1 collapse_monotone⟩
  have h₁ : (ContinuousMap.id _).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun x ↦ by
      rw [Topology.IsUpperSet.specializes_iff_le]
      cases x
      · exact le_rfl
      · exact ⟨rfl, bot_le (α := A)⟩
  have h₂ : (ContinuousMap.const _ apex).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun x ↦ by
      rw [Topology.IsUpperSet.specializes_iff_le]
      cases x
      · exact le_rfl
      · exact fun _ ↦ bot_le (α := A)
  exact (contractible_iff_id_nullhomotopic _).2 ⟨apex, h₁.trans h₂.symm⟩

/-- The space is nonempty. -/
instance nonempty : Nonempty (OrdinalChainStar A) := ⟨apex⟩

/-- The isolated greatest points of the chains defeat every countable subfamily of the cover
by the least neighbourhoods of the least points. -/
theorem not_weaklyLindelof [Uncountable A] : ¬WeaklyLindelofSpace (OrdinalChainStar A) := by
  intro hw
  let U (a : A) : Set (OrdinalChainStar A) := Ici (node a ⊥ bot_le)
  obtain ⟨V, hVU, hV, hd⟩ := hw.out (range U) (by
      rintro _ ⟨a, rfl⟩
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)) (by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | apex => exact ⟨U ⊥, mem_range_self _, fun _ ↦ bot_le (α := A)⟩
    | node a b h => exact ⟨U a, mem_range_self _, rfl, bot_le⟩)
  have hS : (U ⁻¹' V ∪ {⊥}).Countable := by
    refine (hV.preimage_of_injOn fun a _ b _ hab ↦ ?_).union (countable_singleton _)
    have : node a ⊥ bot_le ∈ U b := hab ▸ (le_refl (node a ⊥ bot_le) : _ ∈ U a)
    exact this.1.symm
  obtain ⟨a, ha⟩ : ∃ a, a ∉ U ⁻¹' V ∪ {⊥} := by
    by_contra! h
    exact not_countable_univ (hS.mono fun a _ ↦ h a)
  simp only [mem_union, mem_preimage, mem_singleton_iff, not_or] at ha
  have hO : IsOpen (Ici (node a a le_rfl)) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)
  obtain ⟨x, hx, W, hW, hxW⟩ := hd.inter_open_nonempty _ hO ⟨_, self_mem_Ici⟩
  obtain ⟨b, rfl⟩ := hVU hW
  cases x with
  | apex => exact ha.2 (le_bot_iff.1 (hx ⊥))
  | node c d k =>
    obtain ⟨rfl, -⟩ := hx
    obtain ⟨rfl, -⟩ := hxW
    exact ha.1 hW

omit [OrderBot A] in
/-- An infinite index set has as many points as the space over it. -/
theorem cardinality [Infinite A] : #(OrdinalChainStar A) = #A := by
  refine le_antisymm ?_ (mk_le_of_injective (f := fun a : A ↦ node a a le_rfl) ?_)
  · calc #(OrdinalChainStar A) = #{p : A × A // p.2 ≤ p.1} + 1 := mk_option
      _ ≤ #(A × A) + 1 := by gcongr; exact mk_subtype_le _
      _ = #A := by
        rw [← mul_def, mul_eq_self (aleph0_le_mk A), add_one_eq (aleph0_le_mk A)]
  · exact fun a b h ↦ ((node_inj _ _).1 h).1

/-- A dense set contains the greatest point of every chain other than the least one. -/
theorem density_eq [Infinite A] : Cardinals.density (OrdinalChainStar A) = #A := by
  have hA := aleph0_le_mk A
  refine le_antisymm ((Cardinals.density_le_iff hA).2 ⟨univ, dense_univ, ?_⟩) ?_
  · rw [mk_univ, cardinality]
  obtain ⟨D, hD, hle⟩ := Cardinals.exists_dense_mk_le_density (OrdinalChainStar A)
  have hmem (a : A) (ha : a ≠ ⊥) : node a a le_rfl ∈ D := by
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty (Ici (node a a le_rfl))
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)) ⟨_, self_mem_Ici⟩
    cases x with
    | apex => exact (ha (le_bot_iff.1 (hx ⊥))).elim
    | node c d k =>
      obtain ⟨rfl, hd⟩ := hx
      obtain rfl := k.antisymm hd
      exact hxD
  refine le_trans ?_ hle
  have h : #({⊥}ᶜ : Set A) = #A := mk_compl_of_infinite _ (by
    rw [mk_singleton]; exact one_lt_aleph0.trans_le hA)
  rw [← h]
  exact mk_le_of_injective (f := fun a ↦ (⟨_, hmem a.val a.property⟩ : D)) fun a b hab ↦
    Subtype.ext ((node_inj _ _).1 (congrArg Subtype.val hab)).1

/-- The least points of the chains form an uncountable set without accumulation points. -/
theorem not_countableExtent [Uncountable A] :
    ¬∀ s : Set (OrdinalChainStar A), ¬s.Countable → ∃ x, AccPt x (Filter.principal s) := by
  intro h
  let f (a : A) : OrdinalChainStar A := node a ⊥ bot_le
  have hf : Function.Injective f := fun a b hab ↦ ((node_inj _ _).1 hab).1
  have hsub : (univ : Set A) ⊆ f ⁻¹' range f := fun a _ ↦ mem_range_self a
  obtain ⟨x, hx⟩ := h (range f) fun hc ↦
    not_countable_univ ((hc.preimage_of_injOn hf.injOn).mono hsub)
  rw [accPt_iff_nhds] at hx
  obtain ⟨y, ⟨hy, a, rfl⟩, hne⟩ := hx (Ici x)
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)).mem_nhds self_mem_Ici)
  cases x with
  | apex => exact not_apex_le_node (bot_le (a := a)) hy
  | node c d k =>
    obtain ⟨rfl, hd⟩ := hy
    exact hne ((node_inj _ _).2 ⟨rfl, (le_bot_iff.1 hd).symm⟩)

/-- A refinement of the cover by the least neighbourhoods of the least points of the chains has
a different member for each of these points, and all of these members contain the apex. -/
theorem not_metaLindelof [Uncountable A] : ¬MetaLindelofSpace (OrdinalChainStar A) := by
  intro hm
  let U (a : A) : Set (OrdinalChainStar A) := Ici (node a ⊥ bot_le)
  obtain ⟨V, hV, hc⟩ := hm.refineCover (range U) (by
      rintro _ ⟨a, rfl⟩
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)) (by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | apex => exact ⟨U ⊥, mem_range_self _, fun _ ↦ bot_le (α := A)⟩
    | node a b h => exact ⟨U a, mem_range_self _, rfl, bot_le⟩)
  have hv (a : A) : ∃ v ∈ V 0, node a ⊥ bot_le ∈ v :=
    mem_sUnion.1 ((hV 0).cover ▸ mem_univ (node a ⊥ bot_le))
  choose v hvV hv using hv
  have hinj : Function.Injective v := by
    intro a b hab
    obtain ⟨_, ⟨c, rfl⟩, hsub⟩ := (hV 0).refines _ (hvV a)
    have ha := hsub (hv a)
    have hb := hsub (hab ▸ hv b)
    exact ha.1.symm.trans hb.1
  have hsub : (univ : Set A) ⊆ v ⁻¹' {w ∈ V 0 | apex ∈ w} := fun a _ ↦
    ⟨hvV a, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 ((hV 0).isOpen _ (hvV a))
      ((node_le_apex _).2 fun _ ↦ bot_le) (hv a)⟩
  exact not_countable_univ (((hc apex).preimage_of_injOn hinj.injOn).mono hsub)

omit [OrderBot A] in
/-- Isolated points are dense. -/
private theorem exists_isolated (x : OrdinalChainStar A) :
    ∃ y, x ≤ y ∧ IsOpen ({y} : Set (OrdinalChainStar A)) := by
  have happ : IsOpen ({apex} : Set (OrdinalChainStar A)) := by
    refine Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun y z h hy ↦ ?_
    obtain rfl := hy
    cases z with
    | apex => rfl
    | node a b k => exact (not_apex_le_node k h).elim
  cases x with
  | apex => exact ⟨apex, le_rfl, happ⟩
  | node a b h =>
    by_cases ha : ∀ c, a ≤ c
    · exact ⟨apex, fun c ↦ h.trans (ha c), happ⟩
    · refine ⟨node a a le_rfl, ⟨rfl, h⟩,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun y z hyz hy ↦ ?_⟩
      obtain rfl := hy
      cases z with
      | apex => exact (ha hyz).elim
      | node c d k =>
        obtain ⟨rfl, hd⟩ := hyz
        obtain rfl := hd.antisymm k
        rfl

omit [OrderBot A] in
/-- A dense set contains every isolated point, and the isolated points are dense. -/
instance baire : BaireSpace (OrdinalChainStar A) where
  baire_property f _ hf := by
    refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
    obtain ⟨y, hxy, hy⟩ := exists_isolated x
    refine ⟨y, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hxy hx, mem_iInter.2 fun n ↦ ?_⟩
    obtain ⟨z, hz, hzn⟩ := (hf n).inter_open_nonempty _ hy (singleton_nonempty y)
    exact hz ▸ hzn

omit [OrderBot A] in
/-- Least neighbourhoods are compact. -/
private theorem isCompact_least (x : OrdinalChainStar A) : IsCompact (Ici x) := by
  refine isCompact_of_finite_subcover fun {ι} V hV hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hx self_mem_Ici)
  exact ⟨{i}, fun y hy ↦ mem_iUnion₂.2 ⟨i, by simp,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hV i) hy hi⟩⟩

omit [OrderBot A] in
/-- Two incomparable points have no common upper bound other than the apex. -/
private theorem isCompact_inter_least (x y : OrdinalChainStar A) :
    IsCompact (Ici x ∩ Ici y) := by
  by_cases hxy : x ≤ y
  · rw [inter_eq_right.2 (Ici_subset_Ici.2 hxy)]
    exact isCompact_least y
  by_cases hyx : y ≤ x
  · rw [inter_eq_left.2 (Ici_subset_Ici.2 hyx)]
    exact isCompact_least x
  refine ((finite_singleton (apex : OrdinalChainStar A)).subset fun z hz ↦ ?_).isCompact
  cases z with
  | apex => rfl
  | node a b h => exact ((comparable_below_node hz.1 hz.2).elim hxy hyx).elim

omit [OrderBot A] in
/-- A compact upper set is a finite union of least neighbourhoods. -/
instance coherent : CoherentSpace (OrdinalChainStar A) where
  isCompact_inter K L hK hK' hL hL' := by
    have key {M : Set (OrdinalChainStar A)} (hM : IsCompact M) :
        ∃ t : Finset (OrdinalChainStar A), ↑t ⊆ M ∧ M ⊆ ⋃ x ∈ t, Ici x := by
      obtain ⟨t, ht, h⟩ := hM.elim_nhds_subcover Ici fun x _ ↦
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)).mem_nhds self_mem_Ici
      exact ⟨t, ht, h⟩
    have up {M : Set (OrdinalChainStar A)} (hM : IsSaturated M) {x} (hx : x ∈ M) :
        Ici x ⊆ M := by
      intro y hy
      exact isSaturated_iff_forall_specLE.1 hM x hx y
        (specLE_iff_specializes.2 (Topology.IsUpperSet.specializes_iff_le.2 hy))
    obtain ⟨s, hs, hKs⟩ := key hK
    obtain ⟨t, ht, hLt⟩ := key hL
    have h : K ∩ L = ⋃ x ∈ s, ⋃ y ∈ t, Ici x ∩ Ici y := by
      ext z
      simp only [mem_inter_iff, mem_iUnion, exists_prop]
      constructor
      · rintro ⟨h₁, h₂⟩
        obtain ⟨x, hx, hxz⟩ := mem_iUnion₂.1 (hKs h₁)
        obtain ⟨y, hy, hyz⟩ := mem_iUnion₂.1 (hLt h₂)
        exact ⟨x, hx, y, hy, hxz, hyz⟩
      · rintro ⟨x, hx, y, hy, hxz, hyz⟩
        exact ⟨up hK' (hs hx) hxz, up hL' (ht hy) hyz⟩
    rw [h]
    exact s.isCompact_biUnion fun x _ ↦ t.isCompact_biUnion fun y _ ↦ isCompact_inter_least x y

/-- Partition the least points into classes. A cover subordinate to the unions of the
corresponding least neighbourhoods has a member at the apex for every class. -/
private theorem member_of_class {ι : Type*} (c : A → ι) {W : Set (OrdinalChainStar A)}
    {i : ι} {a : A} (hW : IsOpen W) (haW : node a ⊥ bot_le ∈ W)
    (hWi : W ⊆ ⋃ b ∈ c ⁻¹' {i}, Ici (node b ⊥ bot_le)) : apex ∈ W ∧ c a = i := by
  refine ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hW
    ((node_le_apex _).2 fun _ ↦ bot_le) haW, ?_⟩
  obtain ⟨b, hb, hab⟩ := mem_iUnion₂.1 (hWi haW)
  obtain rfl : b = a := hab.1
  exact hb

private theorem iUnion_class {ι : Type*} (c : A → ι) :
    ⋃ i, ⋃ b ∈ c ⁻¹' {i}, Ici (node b ⊥ bot_le) = (univ : Set (OrdinalChainStar A)) := by
  refine eq_univ_of_forall fun x ↦ ?_
  simp only [mem_iUnion]
  cases x with
  | apex => exact ⟨c ⊥, ⊥, rfl, fun _ ↦ bot_le (α := A)⟩
  | node a b h => exact ⟨c a, a, rfl, rfl, bot_le⟩

private theorem isOpen_class (s : Set A) :
    IsOpen (⋃ b ∈ s, Ici (node b ⊥ bot_le) : Set (OrdinalChainStar A)) :=
  isOpen_biUnion fun _ _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _)

/-- Partition the chains into infinitely many classes. -/
theorem not_countablyMetacompact [Infinite A] :
    ¬CountablyMetacompactSpace (OrdinalChainStar A) := by
  intro hm
  let c : A → ℕ := Function.invFun (Infinite.natEmbedding A)
  have hc : Function.Surjective c := Function.invFun_surjective (Infinite.natEmbedding A).injective
  let U (n : ℕ) : Set (OrdinalChainStar A) := ⋃ b ∈ c ⁻¹' {n}, Ici (node b ⊥ bot_le)
  obtain ⟨V, hVo, hV, hfin, hVU⟩ := hm.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact isOpen_class _) (by rw [sUnion_range]; exact iUnion_class c)
  choose a ha using hc
  have hw (n : ℕ) : ∃ w ∈ V, node (a n) ⊥ bot_le ∈ w :=
    mem_sUnion.1 (hV ▸ mem_univ (node (a n) ⊥ bot_le))
  choose w hwV hw using hw
  have hmem (n : ℕ) : apex ∈ w n := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hVU _ (hwV n)
    exact (member_of_class c (hVo _ (hwV n)) (hw n) h).1
  have hinj : Function.Injective w := by
    intro m n hmn
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hVU _ (hwV m)
    have h₁ := (member_of_class c (hVo _ (hwV m)) (hw m) h).2
    have h₂ := (member_of_class c (hVo _ (hwV m)) (hmn ▸ hw n) h).2
    rw [ha] at h₁ h₂
    exact h₁.trans h₂.symm
  have : Finite {v : V | apex ∈ (v : Set (OrdinalChainStar A))} := hfin apex
  exact not_injective_infinite_finite
    (fun n ↦ (⟨⟨w n, hwV n⟩, hmem n⟩ : {v : V | apex ∈ (v : Set (OrdinalChainStar A))}))
    fun m n h ↦ hinj (congrArg (fun v ↦ v.val.val) h)

/-- Partition the chains into more classes than the proposed bound allows. -/
theorem not_finiteDimensional [Infinite A] :
    ¬FiniteDimensionalSpace (OrdinalChainStar A) := by
  rintro ⟨n, hn⟩
  let e : Fin (n + 2) ↪ A := (Fin.valEmbedding).trans (Infinite.natEmbedding A)
  let c : A → Fin (n + 2) := Function.invFun e
  have hc : Function.Surjective c := Function.invFun_surjective e.injective
  obtain ⟨V, hVo, hVU, hV, hord⟩ := hn (n + 2)
    (fun i ↦ ⋃ b ∈ c ⁻¹' {i}, Ici (node b ⊥ bot_le))
    (fun _ ↦ isOpen_class _) (iUnion_class c)
  have h : {i | (apex : OrdinalChainStar A) ∈ V i} = Set.univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨a, rfl⟩ := hc i
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hV ▸ mem_univ (node a ⊥ bot_le : OrdinalChainStar A))
    obtain ⟨h₁, rfl⟩ := member_of_class c (hVo j) hj (hVU j)
    exact h₁
  have := hord apex
  rw [h, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  omega

omit [OrderBot A] in
/-- The points below a limit position on a chain form an irreducible closed set without a
greatest point. -/
theorem not_quasiSober [Uncountable A] [WellFoundedLT A] :
    ¬QuasiSober (OrdinalChainStar A) := by
  intro hq
  have hinf : ∃ a : A, (Iio a).Infinite := by
    by_contra! h
    have hinj : Function.Injective fun a : A ↦ (Iio a).ncard := by
      refine StrictMono.injective fun a b hab ↦ ?_
      exact ncard_lt_ncard (Iio_ssubset_Iio hab) (h b)
    exact not_countable hinj.countable
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {a : A | (Iio a).Infinite} hinf
  -- There is no greatest position below `a`.
  have hsucc (b : A) (hb : b < a) : ∃ c, b < c ∧ c < a := by
    by_contra! h
    refine hmin b (fun hfin ↦ ha (hfin.insert b |>.subset fun c hc ↦ ?_)) hb
    exact (le_of_not_gt fun hbc ↦ (h c hbc).not_gt hc).eq_or_lt
  let S : Set (OrdinalChainStar A) := {x | ∃ b h, b < a ∧ x = node a b h}
  have hS : IsClosed S := by
    refine Topology.IsUpperSet.isClosed_iff_isLower.2 ?_
    rintro _ y hy ⟨b, h, hb, rfl⟩
    cases y with
    | apex => exact (not_apex_le_node h hy).elim
    | node c d k =>
      obtain ⟨rfl, hd⟩ := hy
      exact ⟨d, k, hd.trans_lt hb, rfl⟩
  have hirr : IsIrreducible S := by
    obtain ⟨b, hb⟩ := ha.nonempty
    refine ⟨⟨_, b, hb.le, hb, rfl⟩, ?_⟩
    rintro U V hU hV ⟨_, ⟨c, hc, hca, rfl⟩, hcU⟩ ⟨_, ⟨d, hd, hda, rfl⟩, hdV⟩
    refine ⟨node a (max c d) (max_le hc hd), ⟨_, _, max_lt hca hda, rfl⟩, ?_, ?_⟩
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU
        ((node_le_node _ _).2 ⟨rfl, le_max_left c d⟩) hcU
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV
        ((node_le_node _ _).2 ⟨rfl, le_max_right c d⟩) hdV
  obtain ⟨x, hx⟩ := hq.sober hirr hS
  obtain ⟨b, h, hb, rfl⟩ := hx.mem
  obtain ⟨c, hbc, hca⟩ := hsucc b hb
  have hc : node a c hca.le ≤ node a b h :=
    Topology.IsUpperSet.specializes_iff_le.1 (hx.specializes ⟨c, hca.le, hca, rfl⟩)
  exact hc.2.not_gt hbc

/-! ### Two index orders -/

/-- The first uncountable ordinal. -/
abbrev OmegaOne := (ℵ₁ : Cardinal.{0}).ord.ToType

/-- The initial ordinal of the successor of `2 ^ 𝔠`. -/
abbrev Large := (Order.succ (2 ^ 𝔠 : Cardinal.{0})).ord.ToType

instance : Uncountable OmegaOne := by
  rw [← aleph0_lt_mk_iff, mk_ord_toType]
  exact aleph0_lt_aleph_one

instance : Uncountable Large := by
  rw [← aleph0_lt_mk_iff, mk_ord_toType]
  exact (aleph0_lt_continuum.trans (cantor _)).trans (Order.lt_succ _)

noncomputable instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot _
noncomputable instance : OrderBot Large := WellFoundedLT.toOrderBot _

/-- The space over the first uncountable ordinal has `ℵ₁` points. -/
theorem omegaOne_cardinality : #(OrdinalChainStar OmegaOne) = ℵ₁ :=
  cardinality.trans (mk_ord_toType _)

/-- Every chain is countable. Take the apex by itself, and at each later stage at most one
point from every chain. -/
theorem omegaOne_countableDimensional :
    CountableDimensionalSpace (OrdinalChainStar OmegaOne) where
  out := by
    have hc (a : OmegaOne) : Countable (Iic a) := by
      have h := Cardinal.mk_Iio_lt a (by rw [mk_ord_toType, Ordinal.type_toType])
      rw [mk_ord_toType, lt_aleph_one_iff, mk_le_aleph0_iff] at h
      rw [← insert_Iio]
      exact ((to_countable (Iio a)).insert a).to_subtype
    choose e he using fun a : OmegaOne ↦ exists_injective_nat (Iic a)
    let S : ℕ → Set (OrdinalChainStar OmegaOne)
      | 0 => {apex}
      | n + 1 => {x | ∃ a b h, x = node a b h ∧ e a ⟨b, h⟩ = n}
    refine ⟨S, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
    · cases x with
      | apex => exact mem_iUnion.2 ⟨0, rfl⟩
      | node a b h => exact mem_iUnion.2 ⟨e a ⟨b, h⟩ + 1, a, b, h, rfl, rfl⟩
    have key : ∀ x ∈ S n, ∀ y ∈ S n, x ≤ y → y = x := by
      intro x hx y hy hxy
      cases n with
      | zero => exact hy.trans hx.symm
      | succ n =>
        obtain ⟨a, b, h, rfl, hb⟩ := hx
        obtain ⟨c, d, k, rfl, hd⟩ := hy
        obtain ⟨rfl, -⟩ := hxy
        obtain rfl := congrArg Subtype.val (he a (hb.trans hd.symm))
        rfl
    have : DiscreteTopology (S n) := by
      refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
      refine ⟨Ici x.val, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici _), ?_⟩
      ext y
      exact ⟨fun h ↦ Subtype.ext (key _ x.property _ y.property h), fun h ↦ h ▸ self_mem_Ici⟩
    infer_instance

/-- Some chain is uncountable, while a zero-dimensional subspace has at most one point on each
chain. -/
theorem large_not_countableDimensional :
    ¬CountableDimensionalSpace (OrdinalChainStar Large) := by
  rintro ⟨S, hS, hz⟩
  obtain ⟨a, ha⟩ : ∃ a : Large, ¬(Iic a).Countable := by
    by_contra! h
    obtain ⟨T, hT⟩ := le_mk_iff_exists_set.1 (show ℵ₁ ≤ #Large by
      rw [mk_ord_toType]
      exact (aleph_one_le_continuum.trans (cantor _).le).trans (Order.le_succ _))
    have hb (b : Large) : ∃ t ∈ T, b ≤ t := by
      by_contra! hb
      have : #T ≤ ℵ₀ := mk_le_aleph0_iff.2
        ((h b).mono fun t ht ↦ (hb t ht).le).to_subtype
      exact (hT ▸ this).not_gt aleph0_lt_aleph_one
    have hu : (Set.univ : Set Large) = ⋃ t : T, Iic (t : Large) :=
      (eq_univ_of_forall fun b ↦ by
        obtain ⟨t, ht, hbt⟩ := hb b
        exact mem_iUnion.2 ⟨⟨t, ht⟩, hbt⟩).symm
    have hle : #Large ≤ ℵ₁ * ℵ₀ := by
      rw [← mk_univ, hu]
      refine (mk_iUnion_le _).trans ?_
      rw [hT]
      gcongr
      exact ciSup_le' fun t ↦ mk_le_aleph0_iff.2 (h t).to_subtype
    rw [mk_ord_toType, aleph_mul_aleph0] at hle
    exact hle.not_gt ((aleph_one_le_continuum.trans (cantor _).le).trans_lt (Order.lt_succ _))
  refine ha (((countable_univ (α := ℕ)).biUnion (t := fun n _ ↦
    {b | ∃ h : b ≤ a, node a b h ∈ S n}) fun n _ ↦ Subsingleton.countable ?_).mono ?_)
  · rintro b ⟨hb, hbS⟩ c ⟨hc, hcS⟩
    have := hz n
    have key {x y : S n} (h : (x : OrdinalChainStar Large) ≤ y) : x = y := by
      have hs : y ⤳ x := (subtype_specializes_iff _ _).2
        (Topology.IsUpperSet.specializes_iff_le.2 h)
      exact hs.eq.symm
    rcases le_total b c with h | h
    · exact ((node_inj _ _).1 (congrArg Subtype.val
        (key (x := ⟨_, hbS⟩) (y := ⟨_, hcS⟩) ⟨rfl, h⟩))).2
    · exact ((node_inj _ _).1 (congrArg Subtype.val
        (key (x := ⟨_, hcS⟩) (y := ⟨_, hbS⟩) ⟨rfl, h⟩))).2.symm
  · intro b hb
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hS ▸ mem_univ (node a b hb))
    exact mem_iUnion₂.2 ⟨n, trivial, hb, hn⟩

/-- The space over the larger ordinal has more than `2 ^ 𝔠` points. -/
theorem large_cardinality : ¬#(OrdinalChainStar Large) ≤ 2 ^ 𝔠 := by
  rw [cardinality, mk_ord_toType, not_le]
  exact Order.lt_succ _

/-- The space over the larger ordinal has no dense set of size at most `𝔠`. -/
theorem large_density : ¬Cardinals.density (OrdinalChainStar Large) ≤ 𝔠 := by
  rw [density_eq, mk_ord_toType, not_le]
  exact (cantor _).trans (Order.lt_succ _)

end OrdinalChainStar

end TopologyByExample
