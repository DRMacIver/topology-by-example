/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer027
public import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Collapsing a set to `ω₂`

For a set `A` of the ground model, the conditions are the partial functions of size at most `ℵ₁`
from `ω₂` to `A`. The union of an increasing sequence of conditions of length at most `ω₁` is a
condition. So for `ℵ₁` given properties, each inherited by stronger conditions, there are densely
many conditions which settle all of them, and the forcing adds no sequence of length `ω₁` of
elements of a ground-model set. The union of the generic filter maps a subset of `ω₂` onto `A`. When
`A` is the power set of `ω₁` and `𝔠 = ℵ₂`, the extension satisfies `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A p q δ c : ZFSet.{u}}

/-- The partial functions of size at most `ℵ₁` from `ω₂` to `A`. -/
@[expose] noncomputable def collapseConds (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ IsFunction p ∧ SmallIn M p) (powersetIn M (ZFSet.prod (aleph2In M) A))

theorem mem_collapseConds (hA : A ∈ M) : p ∈ collapseConds M A ↔
    p ∈ M ∧ p ⊆ ZFSet.prod (aleph2In M) A ∧ IsFunction p ∧ SmallIn M p := by
  unfold collapseConds
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem aleph2In_mem hA), and_assoc]

theorem collapseConds_mem (hA : A ∈ M) : collapseConds M A ∈ M :=
  sep_mem_of_definable (((Delta0Pred.isFunction trans nonempty 0).toDefinable.and
    (definable1_smallIn (M := M))).of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem (prod_mem aleph2In_mem hA))

theorem empty_mem_collapseConds (hA : A ∈ M) : ∅ ∈ collapseConds M A :=
  (mem_collapseConds hA).mpr ⟨empty_mem _, ZFSet.empty_subset _,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, smallIn_empty⟩

theorem pair_mem_collapseOrder {P a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep (fun a b ↦ b ⊆ a) P P ↔ a ∈ P ∧ b ∈ P ∧ b ⊆ a := by
  rw [ZFSet.mem_pairSep]
  refine ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

/-- The poset of partial functions of size at most `ℵ₁` from `ω₂` to `A`, ordered by reverse
inclusion. -/
@[expose] noncomputable def collapseAleph2Poset (M : Set ZFSet.{u}) [TransitiveModel M]
    (A : ZFSet.{u}) (hA : A ∈ M) : ForcingPoset M where
  P := collapseConds M A
  le := ZFSet.pairSep (fun a b ↦ b ⊆ a) (collapseConds M A) (collapseConds M A)
  one := ∅
  P_mem := collapseConds_mem hA
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (collapseConds_mem hA) (collapseConds_mem hA)
  one_mem := empty_mem M
  one_mem_P := empty_mem_collapseConds hA
  le_subset := fun _ hz ↦
    let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hz
    he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hp ↦ pair_mem_collapseOrder.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun _ _ _ hpq hqr ↦
    let ⟨hp, _, h⟩ := pair_mem_collapseOrder.mp hpq
    let ⟨_, hr, h'⟩ := pair_mem_collapseOrder.mp hqr
    pair_mem_collapseOrder.mpr ⟨hp, hr, fun _ hx ↦ h (h' hx)⟩
  le_one := fun _ hp ↦
    pair_mem_collapseOrder.mpr ⟨hp, empty_mem_collapseConds hA, ZFSet.empty_subset _⟩

theorem poset_le_iff (hA : A ∈ M) : (collapseAleph2Poset M A hA).Le p q ↔
    p ∈ collapseConds M A ∧ q ∈ collapseConds M A ∧ q ⊆ p :=
  pair_mem_collapseOrder

private theorem mem_poset (hA : A ∈ M) :
    p ∈ (collapseAleph2Poset M A hA).P ↔ p ∈ collapseConds M A :=
  Iff.rfl

/-- Increasing sequences of conditions of length at most `ω₁` have upper bounds. -/
private theorem exists_bound (hA : A ∈ M) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ)
    (h1 : δ ⊆ aleph1In M) (hc : c ∈ M) (hcf : ZFSet.IsFunc δ (collapseConds M A) c)
    (hq : q ∈ collapseConds M A)
    (hqc : ∀ η ∈ δ, q ⊆ apply c η) (hm : ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η) :
    ∃ p ∈ collapseConds M A, q ⊆ p ∧ ∀ η ∈ δ, apply c η ⊆ p := by
  by_cases h0 : ∃ η, η ∈ δ
  swap
  · exact ⟨q, hq, fun _ h ↦ h, fun η hη ↦ (h0 ⟨η, hη⟩).elim⟩
  obtain ⟨η₀, hη₀⟩ := h0
  have hsub {η : ZFSet.{u}} (hη : η ∈ δ) : apply c η ⊆ ZFSet.sUnion (ran c) := fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨η, pair_apply hcf hη⟩, hx⟩
  have hinv {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion (ran c)) : ∃ η ∈ δ, x ∈ apply c η := by
    obtain ⟨u, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hu
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hcf.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hη).symm ▸ hx⟩
  have hC {η : ZFSet.{u}} (hη : η ∈ δ) := (mem_collapseConds hA).mp (apply_mem_codomain hcf hη)
  refine ⟨ZFSet.sUnion (ran c), (mem_collapseConds hA).mpr ⟨sUnion_mem (ran_mem hc), fun x hx ↦ ?_,
    ⟨fun x hx ↦ ?_, fun a b₁ b₂ hb₁ hb₂ ↦ ?_⟩, ?_⟩, fun x hx ↦ hsub hη₀ (hqc _ hη₀ hx),
    fun η hη ↦ hsub hη⟩
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.1 hx
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.2.1.1 x hx
  · obtain ⟨η, hη, h1⟩ := hinv hb₁
    obtain ⟨ζ, hζ, h2⟩ := hinv hb₂
    rcases (ho.mem hη).mem_trichotomous (ho.mem hζ) with h | rfl | h
    · exact (hC hζ).2.2.1.2 a b₁ b₂ (hm ζ hζ η h h1) h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 (hm η hη ζ h h2)
  · exact hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hδ (hasInjectionIn_of_subset hδ h1) hc (isFunction_of_isFunc hcf)
      (dom_eq_of_isFunc hcf) fun η hη ↦ (hC hη).2.2.2

/-- Below any condition there is one which settles, for each of `ℵ₁` properties inherited by
stronger conditions, whether the property holds for any stronger condition. -/
private theorem exists_settling (hA : A ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R)
    (hm : ∀ ξ ∈ aleph1In M, ∀ p ∈ collapseConds M A, ∀ q ∈ collapseConds M A, p ⊆ q →
      R ξ p → R ξ q) (hq : q ∈ collapseConds M A) :
    ∃ p ∈ collapseConds M A, q ⊆ p ∧
      ∀ ξ ∈ aleph1In M, R ξ p ∨ ∀ r ∈ collapseConds M A, p ⊆ r → ¬ R ξ r := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := collapseConds_mem hA
  have ho := isOrdinal_aleph1In (M := M)
  let S (ξ p : ZFSet.{u}) := R ξ p ∨ ∀ r ∈ collapseConds M A, p ⊆ r → ¬ R ξ r
  have hS : Definable2 M S := (hR.or (DefinablePred.ball_const trans hP
    ((PureDelta0.subset 2 0).toDefinablePred.imp
      (hR.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ ↦ Iff.rfl
  let Step (ξ c p : ZFSet.{u}) := q ⊆ p ∧
    (∀ η ∈ ξ, ∀ r ∈ collapseConds M A, ZFSet.pair η r ∈ c → r ⊆ p) ∧ S ξ p
  have hStep : Definable3 M Step := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 ⊆ ρ 2 ∧
        ∀ η ∈ ρ 0, ∀ r ∈ ρ 4, ZFSet.pair η r ∈ ρ 1 → r ⊆ ρ 2) :=
      (PureDelta0.subset 3 2).and (PureDelta0.ball 0 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.subset 0 4))))
    exact ((h.toDefinable3 (M := M) [q, collapseConds M A] (by simp [hP, trans hP hq])).and
      (hS.reindex (fun | 0 => 0 | _ => 2))).of_iff fun _ _ ↦ and_assoc
  have hprev {δ c : ZFSet.{u}} (hcf : ZFSet.IsFunc δ (collapseConds M A) c)
      (hs : ∀ η ∈ δ, Step η (restrict c η) (apply c η)) (hδ : ZFSet.IsOrdinal δ) :
      (∀ η ∈ δ, q ⊆ apply c η) ∧ ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η := by
    refine ⟨fun η hη ↦ (hs η hη).1, fun η hη ζ hζ ↦ ?_⟩
    have hζδ := hδ.isTransitive _ hη hζ
    exact (hs η hη).2.1 ζ hζ _ (apply_mem_codomain hcf hζδ)
      (pair_mem_restrict.mpr ⟨pair_apply hcf hζδ, hζ⟩)
  obtain ⟨c, hc, hs⟩ := exists_ord_seq_of_step h1 ho hP hq hStep fun ξ hξ c hc hcf hs ↦ by
    obtain ⟨hqc, hcm⟩ := hprev hcf hs (ho.mem hξ)
    obtain ⟨p, hp, hqp, hcp⟩ :=
      exists_bound hA (trans h1 hξ) (ho.mem hξ) (ho.isTransitive _ hξ) hc hcf hq hqc hcm
    have hup {r : ZFSet.{u}} (hpr : p ⊆ r) : ∀ η ∈ ξ, ∀ s ∈ collapseConds M A, ZFSet.pair η s ∈ c →
        s ⊆ r := fun η hη s _ hηs x hx ↦
      hpr (hcp η hη ((apply_eq_of_mem (isFunction_of_isFunc hcf) hηs).symm ▸ hx))
    by_cases h : ∃ r ∈ collapseConds M A, p ⊆ r ∧ R ξ r
    · obtain ⟨r, hr, hpr, h⟩ := h
      exact ⟨r, hr, fun x hx ↦ hpr (hqp hx), hup hpr, .inl h⟩
    · push Not at h
      exact ⟨p, hp, hqp, hup fun _ h ↦ h, .inr h⟩
  obtain ⟨hc, hcf⟩ := (mem_funsIn h1 hP).mp hc
  obtain ⟨hqc, hcm⟩ := hprev hcf hs ho
  obtain ⟨p, hp, hqp, hcp⟩ := exists_bound hA h1 ho (fun _ h ↦ h) hc hcf hq hqc hcm
  refine ⟨p, hp, hqp, fun ξ hξ ↦ (hs ξ hξ).2.2.imp
    (hm ξ hξ _ (apply_mem_codomain hcf hξ) p hp (hcp ξ hξ)) fun h r hr hpr ↦
      h r hr fun x hx ↦ hpr (hcp ξ hξ hx)⟩

/-- Every element of `A` is a value of densely many conditions. -/
private theorem exists_value (hA : A ∈ M) (hp : p ∈ collapseConds M A) {a : ZFSet.{u}}
    (ha : a ∈ A) :
    ∃ r ∈ collapseConds M A, p ⊆ r ∧ ∃ α ∈ aleph2In M, ZFSet.pair α a ∈ r := by
  obtain ⟨hpM, hpA, hpf, hps⟩ := (mem_collapseConds hA).mp hp
  have h2 : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨α, hα, hαp⟩ : ∃ α ∈ aleph2In M, ∀ b, ZFSet.pair α b ∉ p := by
    by_contra! hno
    have hpfun : ZFSet.IsFunc (aleph2In M) A p := ⟨hpA, fun α hα ↦
      let ⟨b, hb⟩ := hno α hα
      ⟨b, hb, fun _ hc ↦ hpf.2 _ _ _ hc hb⟩⟩
    have hQ : Definable2 M (fun α z ↦ ∃ b ∈ ran p, z = ZFSet.pair α b) :=
      (DefinablePred.bex_const trans (ran_mem hpM)
        (PureDelta0.isPair 1 0 2).toDefinablePred).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable h2 hpM hQ fun α hα ↦
      ⟨_, pair_apply hpfun hα, _, mem_ran.mpr ⟨α, pair_apply hpfun hα⟩, rfl⟩
    refine not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans h2 hpM aleph1In_mem
      ⟨F, hF, hFf, fun α hα β hβ z _ hz hz' ↦ ?_⟩ hps)
    obtain ⟨b, -, hb⟩ := h α hα
    obtain ⟨b', -, hb'⟩ := h β hβ
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hz] at hb
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hz'] at hb'
    exact (ZFSet.pair_inj.mp (hb.symm.trans hb')).1
  have hz := pair_mem (trans h2 hα) (trans hA ha)
  refine ⟨insert (ZFSet.pair α a) p, (mem_collapseConds hA).mpr ⟨insert_mem hz hpM, fun x hx ↦ ?_,
    ⟨fun x hx ↦ ?_, fun x b₁ b₂ h₁ h₂ ↦ ?_⟩, smallIn_insert hz hpM hps⟩,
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
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- Collapsing a set to `ω₂` adds no `ω₁`-sequence of elements of a ground-model set. -/
theorem collapseAleph2_noNewAleph1Sequences :
    NoNewAleph1Sequences M.carrier (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier := by
  refine ⟨subset_genericExtension _ hG.one_mem, fun Z hZ f hf hfZ ↦ ?_⟩
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := collapseConds_mem hA
  let W := ZFSet.prod (aleph1In M.carrier) Z
  have hW : W ∈ M.carrier := prod_mem h1 hZ
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M _ hG hf hW
  let R (n t : ZFSet.{u}) := ∃ x ∈ Z, ∃ z ∈ W, z = ZFSet.pair n x ∧ ZFSet.pair t z ∈ E
  have hR : Definable2 M.carrier R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 0) x ∧ ZFSet.pair (ρ 1) z ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 3 0 6)))
    exact (h.toDefinable2 (M := M.carrier) [Z, W, E] (by simp [hZ, hW, hE])).of_iff
      fun _ _ ↦ Iff.rfl
  have hQ : Definable1 M.carrier (fun t ↦ ∀ n ∈ aleph1In M.carrier, R n t ∨
      ∀ y ∈ collapseConds M.carrier A, t ⊆ y → ¬ R n y) :=
    (DefinablePred.ball_const trans h1 ((hR.of_iff fun _ _ ↦ Iff.rfl).or
      (DefinablePred.ball_const trans hP ((PureDelta0.subset 2 0).toDefinablePred.imp
        (hR.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    have hq := (mem_poset hA).mp hq
    obtain ⟨x, hx, hqx, h⟩ := exists_settling hA hR
      (fun n _ y hy z hz hyz ⟨x, hx, w, hw, he, h⟩ ↦
        ⟨x, hx, w, hw, he, hmono y z w ((poset_le_iff hA).mpr ⟨hz, hy, hyz⟩) h⟩) hq
    exact ⟨x, (mem_poset hA).mpr hx, (poset_le_iff hA).mpr ⟨hx, hq, hqx⟩, h⟩
  have he : f = ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ E) W := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ⟨hfZ.1 hz, ?_⟩, fun ⟨hz, h⟩ ↦ (hfE z hz).mpr ⟨t, htG, h⟩⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfZ.1 hz)
    obtain ⟨x', hx', _, hw, rfl, h⟩ := (ht n hn).resolve_right fun h ↦ by
      obtain ⟨p, hpG, hp⟩ := (hfE _ (hfZ.1 hz)).mp hz
      obtain ⟨r, -, hrt, hrp⟩ := hG.directed htG hpG
      have hrt := (poset_le_iff hA).mp hrt
      exact h r hrt.1 hrt.2.2 ⟨x, hx, _, hfZ.1 hz, rfl, hmono p r _ hrp hp⟩
    obtain rfl := (isFunction_of_isFunc hfZ).2 n x x' hz ((hfE _ hw).mpr ⟨t, htG, h⟩)
    exact h
  rw [he]
  exact sep_mem_of_definable ((Delta0Pred.pair_mem_const trans nonempty hE 0 1).toDefinable.spec
    (M.model.trans hP ((mem_poset hA).mp (hG.subset htG))) |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) hW

/-- After collapsing `A` to `ω₂`, the set `A` has size at most `ℵ₂`. -/
theorem collapseAleph2_hasInjectionIn :
    HasInjectionIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier A
      (aleph2In (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier) := by
  let P := collapseAleph2Poset M.carrier A hA
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  rw [(collapseAleph2_noNewAleph1Sequences M hA hG).aleph2In_eq]
  let F := ZFSet.sUnion (genericSet P G)
  have hF : F ∈ N := sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter)
  have hmem {z : ZFSet.{u}} : z ∈ F ↔ ∃ p ∈ G, z ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ mem_genericSet hG.subset
  have hR : Definable2 N (fun a α ↦ ZFSet.pair α a ∈ F) :=
    (Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable
  obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable (hs hA) (hs h2) hR fun a ha ↦ by
    have hQ : Definable1 M.carrier (fun p ↦ ∃ α ∈ aleph2In M.carrier, ZFSet.pair α a ∈ p) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ α ∈ ρ 1, ZFSet.pair α (ρ 2) ∈ ρ 0) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 3 1)
      exact (h.toDefinable1 (M := M.carrier) [aleph2In M.carrier, a]
        (by simp [h2, M.model.trans hA ha])).of_iff fun _ _ ↦ Iff.rfl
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
  exact ((mem_collapseConds hA).mp hrp.1).2.2.1.2 α a b (hrp.2.2 hap)
    (((poset_le_iff hA).mp hrq).2.2 hbq)

/-- The poset which collapses the power set of `ω₁` to `ω₂`. -/
noncomputable abbrev powerCollapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] :
    ForcingPoset M :=
  collapseAleph2Poset M (powersetIn M (aleph1In M)) (powersetIn_mem aleph1In_mem)

/-- Collapsing the power set of `ω₁` to `ω₂` over a model of `𝔠 = ℵ₂` gives `2^ℵ₁ = 𝔠`. -/
theorem powerCollapse_powerAleph1EqContinuumIn {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hc : ContinuumEqAleph2In M.carrier)
    (hG : IsGeneric (powerCollapsePoset M.carrier) G) :
    PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hA : powersetIn M.carrier (aleph1In M.carrier) ∈ M.carrier := powersetIn_mem aleph1In_mem
  have h := collapseAleph2_noNewAleph1Sequences M hA hG
  unfold PowerAleph1EqContinuumIn
  rw [h.powersetIn_aleph1In_eq]
  exact hasInjectionIn_trans (h.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
    (collapseAleph2_hasInjectionIn M hA hG) (h.continuumEqAleph2In hc).1

end TopologyByExample.Forcing
