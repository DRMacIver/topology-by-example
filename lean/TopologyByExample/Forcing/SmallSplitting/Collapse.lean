/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Collapsing a set to `ω₃`

For a set `A` of the ground model, the conditions are the partial functions of size at most `ℵ₂`
from `ω₃` to `A`. The union of a decreasing sequence of conditions of length at most `ω₂` is a
condition, so the forcing adds no sequence of length `ω₂` of elements of a ground-model set. Hence
`ω₁`, `ω₂` and `ω₃` stay the same, and in the extension `A` has size at most `ℵ₃`. When `A` is the
power set of `ω` and `𝔠 > ℵ₂`, the extension satisfies `𝔠 = ℵ₃`.

The proof follows that for `collapseAleph2Poset` in `TopologyByExample.Forcing.PowerCollapse`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A p q : ZFSet.{u}}

/-- The partial functions of size at most `ℵ₂` from `ω₃` to `A`. -/
private noncomputable def conds (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ IsFunction p ∧ HasInjectionIn M p (aleph2In M))
    (powersetIn M (ZFSet.prod (aleph3In M) A))

private theorem mem_conds (hA : A ∈ M) : p ∈ conds M A ↔
    p ∈ M ∧ p ⊆ ZFSet.prod (aleph3In M) A ∧ IsFunction p ∧ HasInjectionIn M p (aleph2In M) := by
  unfold conds
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem aleph3In_mem hA), and_assoc]

private theorem definable_small : Definable1 M (fun p ↦ HasInjectionIn M p (aleph2In M)) := by
  have h2 : aleph2In M ∈ M := aleph2In_mem
  exact (DefinablePred.ex ((Delta0Pred.isInjection trans nonempty 2 0 1).spec
    h2).toDefinable).of_iff fun _ _ ↦ Iff.rfl

private theorem conds_mem (hA : A ∈ M) : conds M A ∈ M :=
  sep_mem_of_definable (((Delta0Pred.isFunction trans nonempty 0).toDefinable.and
    (definable_small (M := M))).of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem (prod_mem aleph3In_mem hA))

private theorem empty_mem_conds (hA : A ∈ M) : ∅ ∈ conds M A :=
  (mem_conds hA).mpr ⟨empty_mem _, ZFSet.empty_subset _, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩

private theorem pair_mem_order {P a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep (fun a b ↦ b ⊆ a) P P ↔ a ∈ P ∧ b ∈ P ∧ b ⊆ a := by
  rw [ZFSet.mem_pairSep]
  refine ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

/-- The poset of partial functions of size at most `ℵ₂` from `ω₃` to `A`, ordered by reverse
inclusion. -/
noncomputable def collapseAleph3Poset (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u})
    (hA : A ∈ M) : ForcingPoset M where
  P := conds M A
  le := ZFSet.pairSep (fun a b ↦ b ⊆ a) (conds M A) (conds M A)
  one := ∅
  P_mem := conds_mem hA
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (conds_mem hA) (conds_mem hA)
  one_mem := empty_mem M
  one_mem_P := empty_mem_conds hA
  le_subset := fun _ hz ↦
    let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hz
    he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hp ↦ pair_mem_order.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun _ _ _ hpq hqr ↦
    let ⟨hp, _, h⟩ := pair_mem_order.mp hpq
    let ⟨_, hr, h'⟩ := pair_mem_order.mp hqr
    pair_mem_order.mpr ⟨hp, hr, fun _ hx ↦ h (h' hx)⟩
  le_one := fun _ hp ↦ pair_mem_order.mpr ⟨hp, empty_mem_conds hA, ZFSet.empty_subset _⟩

private theorem poset_le_iff (hA : A ∈ M) : (collapseAleph3Poset M A hA).Le p q ↔
    p ∈ conds M A ∧ q ∈ conds M A ∧ q ⊆ p :=
  pair_mem_order

private theorem mem_poset (hA : A ∈ M) : p ∈ (collapseAleph3Poset M A hA).P ↔ p ∈ conds M A :=
  Iff.rfl

private theorem pair_apply {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-- Decreasing sequences of conditions of length at most `ω₂` have lower bounds. -/
private theorem closedThrough (hA : A ∈ M) :
    ClosedThroughIn (collapseAleph3Poset M A hA) (aleph2In M) := by
  intro δ c hδ ho h2 ⟨hc, hcf, hdesc⟩
  have hm {η ζ : ZFSet.{u}} (hη : η ∈ δ) (hζ : ζ ∈ η) : apply c ζ ⊆ apply c η :=
    ((poset_le_iff hA).mp (hdesc ζ (ho.isTransitive _ hη hζ) η hη hζ)).2.2
  have hinv {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion (ran c)) : ∃ η ∈ δ, x ∈ apply c η := by
    obtain ⟨u, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hu
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hcf.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hη).symm ▸ hx⟩
  have hC {η : ZFSet.{u}} (hη : η ∈ δ) := (mem_conds hA).mp (apply_mem_codomain hcf hη)
  have hU : ZFSet.sUnion (ran c) ∈ conds M A := by
    refine (mem_conds hA).mpr ⟨sUnion_mem (ran_mem hc), fun x hx ↦ ?_,
      ⟨fun x hx ↦ ?_, fun a b₁ b₂ hb₁ hb₂ ↦ ?_⟩, ?_⟩
    · obtain ⟨η, hη, hx⟩ := hinv hx
      exact (hC hη).2.1 hx
    · obtain ⟨η, hη, hx⟩ := hinv hx
      exact (hC hη).2.2.1.1 x hx
    · obtain ⟨η, hη, h1⟩ := hinv hb₁
      obtain ⟨ζ, hζ, h2⟩ := hinv hb₂
      rcases (ho.mem hη).mem_trichotomous (ho.mem hζ) with h | rfl | h
      · exact (hC hζ).2.2.1.2 a b₁ b₂ (hm hζ h h1) h2
      · exact (hC hη).2.2.1.2 a b₁ b₂ h1 h2
      · exact (hC hη).2.2.1.2 a b₁ b₂ h1 (hm hη h h2)
    · exact hasInjectionIn_sUnion_of_indexed_card aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hδ (hasInjectionIn_of_subset hδ h2) hc
        (isFunction_of_isFunc hcf) (dom_eq_of_isFunc hcf) fun η hη ↦ (hC hη).2.2.2
  exact ⟨_, hU, fun η hη ↦ (poset_le_iff hA).mpr ⟨hU, apply_mem_codomain hcf hη, fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨η, pair_apply hcf hη⟩, hx⟩⟩⟩

/-- Every element of `A` is a value of densely many conditions. -/
private theorem exists_value (hA : A ∈ M) (hp : p ∈ conds M A) {a : ZFSet.{u}} (ha : a ∈ A) :
    ∃ r ∈ conds M A, p ⊆ r ∧ ∃ α ∈ aleph3In M, ZFSet.pair α a ∈ r := by
  obtain ⟨hpM, hpA, hpf, hps⟩ := (mem_conds hA).mp hp
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h3 : aleph3In M ∈ M := aleph3In_mem
  obtain ⟨α, hα, hαp⟩ : ∃ α ∈ aleph3In M, ∀ b, ZFSet.pair α b ∉ p := by
    by_contra! hno
    have hpfun : ZFSet.IsFunc (aleph3In M) A p := ⟨hpA, fun α hα ↦
      let ⟨b, hb⟩ := hno α hα
      ⟨b, hb, fun _ hc ↦ hpf.2 _ _ _ hc hb⟩⟩
    have hQ : Definable2 M (fun α z ↦ ∃ b ∈ ran p, z = ZFSet.pair α b) :=
      (DefinablePred.bex_const trans (ran_mem hpM)
        (PureDelta0.isPair 1 0 2).toDefinablePred).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable h3 hpM hQ fun α hα ↦
      ⟨_, pair_apply hpfun hα, _, mem_ran.mpr ⟨α, pair_apply hpfun hα⟩, rfl⟩
    refine not_hasInjectionIn_cardSuccIn h2 (hasInjectionIn_trans h3 hpM h2
      ⟨F, hF, hFf, fun α hα β hβ z _ hz hz' ↦ ?_⟩ hps)
    obtain ⟨b, -, hb⟩ := h α hα
    obtain ⟨b', -, hb'⟩ := h β hβ
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hz] at hb
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hz'] at hb'
    exact (ZFSet.pair_inj.mp (hb.symm.trans hb')).1
  have hz := pair_mem (trans h3 hα) (trans hA ha)
  have hins : HasInjectionIn M (insert (ZFSet.pair α a) p) (aleph2In M) := by
    rw [ZFSet.insert_eq]
    exact hasInjectionIn_union_of_card h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
      (singleton_mem hz) hpM (hasInjectionIn_trans (singleton_mem hz) omega_mem h2
        (isCountableIn_singleton hz) (hasInjectionIn_of_subset omega_mem
          (omega_subset_alephNatIn 2))) hps
  refine ⟨insert (ZFSet.pair α a) p, (mem_conds hA).mpr ⟨insert_mem hz hpM, fun x hx ↦ ?_,
    ⟨fun x hx ↦ ?_, fun x b₁ b₂ h₁ h₂ ↦ ?_⟩, hins⟩,
    fun x hx ↦ ZFSet.mem_insert_of_mem _ hx, α, hα, ZFSet.mem_insert _ _⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ZFSet.pair_mem_prod.mpr ⟨hα, ha⟩
    · exact hpA hx
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ⟨α, a, rfl⟩
    · exact hpf.1 x hx
  · rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
    · exact (ZFSet.pair_inj.mp (h₁.trans h₂.symm)).2
    · exact (hαp b₂ ((ZFSet.pair_inj.mp h₁).1 ▸ h₂)).elim
    · exact (hαp b₁ ((ZFSet.pair_inj.mp h₂).1 ▸ h₁)).elim
    · exact hpf.2 x b₁ b₂ h₁ h₂

end Ground

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph3Poset M.carrier A hA) G)

/-- Collapsing a set to `ω₃` adds no `ω₂`-sequence of elements of a ground-model set. -/
theorem collapseAleph3_noNewFunctions {Z f : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hf : f ∈ (M.extend (collapseAleph3Poset M.carrier A hA) hG).carrier)
    (hfZ : ZFSet.IsFunc (aleph2In M.carrier) Z f) : f ∈ M.carrier :=
  closedThrough_no_new_funs M _ aleph2In_mem isOrdinal_aleph2In (omega_subset_alephNatIn 2)
    (closedThrough hA) hG hZ hf hfZ

/-- Collapsing a set to `ω₃` adds no `ω₁`-sequence of elements of a ground-model set. -/
theorem collapseAleph3_noNewAleph1Sequences :
    NoNewAleph1Sequences M.carrier (M.extend (collapseAleph3Poset M.carrier A hA) hG).carrier :=
  ⟨subset_genericExtension _ hG.one_mem, fun _ hZ _ hf hfZ ↦
    closedThrough_no_new_funs M _ aleph1In_mem isOrdinal_aleph1In omega_subset_aleph1In
      (fun hδ ho h1 hc ↦ closedThrough hA hδ ho
        (fun _ hx ↦ isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In (h1 hx)) hc)
      hG hZ hf hfZ⟩

/-- Collapsing a set to `ω₃` does not change `ω₃`. -/
theorem collapseAleph3_aleph3In_eq :
    aleph3In (M.extend (collapseAleph3Poset M.carrier A hA) hG).carrier = aleph3In M.carrier := by
  have h := collapseAleph3_noNewAleph1Sequences M hA hG
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h3 : aleph3In M.carrier ∈ M.carrier := aleph3In_mem
  change cardSuccIn _ (aleph2In _) = _
  rw [h.aleph2In_eq]
  refine (eq_cardSuccIn_of_char (h.subset h2) isOrdinal_aleph3In (fun hi ↦ ?_) fun α hα ↦
    h.up (hasInjectionIn_of_mem_cardSuccIn h2 hα)).symm
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (h.subset h3) (h.subset h2)
    (omega_subset_alephNatIn 3 (zfNat_mem_omega 0)) hi
  exact not_hasInjectionIn_cardSuccIn h2 (hasInjectionIn_of_hasSurjectionIn h3 h2
    ⟨f, collapseAleph3_noNewFunctions M hA hG h3 hf hfs.1, hfs⟩)

/-- After collapsing `A` to `ω₃`, the set `A` has size at most `ℵ₃`. -/
theorem collapseAleph3_hasInjectionIn :
    HasInjectionIn (M.extend (collapseAleph3Poset M.carrier A hA) hG).carrier A
      (aleph3In (M.extend (collapseAleph3Poset M.carrier A hA) hG).carrier) := by
  let P := collapseAleph3Poset M.carrier A hA
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h3 : aleph3In M.carrier ∈ M.carrier := aleph3In_mem
  rw [collapseAleph3_aleph3In_eq M hA hG]
  let F := ZFSet.sUnion (genericSet P G)
  have hF : F ∈ N := sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter)
  have hmem {z : ZFSet.{u}} : z ∈ F ↔ ∃ p ∈ G, z ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ mem_genericSet hG.subset
  have hR : Definable2 N (fun a α ↦ ZFSet.pair α a ∈ F) :=
    (Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable
  obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable (hs hA) (hs h3) hR fun a ha ↦ by
    have hQ : Definable1 M.carrier (fun p ↦ ∃ α ∈ aleph3In M.carrier, ZFSet.pair α a ∈ p) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ α ∈ ρ 1, ZFSet.pair α (ρ 2) ∈ ρ 0) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 3 1)
      exact (h.toDefinable1 (M := M.carrier) [aleph3In M.carrier, a]
        (by simp [h3, M.model.trans hA ha])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨p, hp, ⟨α, hα, hαp⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
      obtain ⟨r, hr, hqr, h⟩ := exists_value hA ((mem_poset hA).mp hq) ha
      exact ⟨r, (mem_poset hA).mpr hr, (poset_le_iff hA).mpr ⟨hr, (mem_poset hA).mp hq, hqr⟩, h⟩
    exact ⟨α, hα, hmem.mpr ⟨p, hp, hαp⟩⟩
  refine ⟨g, hg, hgf, fun a ha b hb α _ hα hα' ↦ ?_⟩
  have h₁ := h a ha
  have h₂ := h b hb
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hα] at h₁
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hα'] at h₂
  obtain ⟨p, hp, hap⟩ := hmem.mp h₁
  obtain ⟨q, hq, hbq⟩ := hmem.mp h₂
  obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
  have hrp := (poset_le_iff hA).mp hrp
  exact ((mem_conds hA).mp hrp.1).2.2.1.2 α a b (hrp.2.2 hap) (((poset_le_iff hA).mp hrq).2.2 hbq)

end TopologyByExample.Forcing
