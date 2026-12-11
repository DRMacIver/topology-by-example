/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Sentences
public import TopologyByExample.Forcing.Bridge.Universe
public import TopologyByExample.OpenProblems.FrontierMined

/-!
# Ambient faithfulness of the three perfect normality sentences

Encode the points by distinct sets and iterate the image construction for subsets and
families of subsets. Conversely every ZF set is the image of a small type. In the ambient
universe the coded topology and each covering and separation property correspond to
their usual counterparts on this type.

The final construction packages three certificates from two positive models and
a joint negative model. The companion proofs supply both models for TBE-OP-4864.
The nonseparability questions still need the compact witness and the joint exclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing FrontierMined

/-! ## Coding arbitrary spaces in the ambient universe -/

open Set TopologicalSpace
open scoped Cardinal

variable {α : Type} (e : α ↪ ZFSet.{0})

/-- The image of a subset under the point coding. Iteration encodes families of sets. -/
def code : Set α ↪ ZFSet.{0} where
  toFun S := ZFSet.range fun a : S ↦ e a
  inj' := by
    intro S T h
    have aux (R : Set α) (a : α) : e a ∈ ZFSet.range (fun b : R ↦ e b) ↔ a ∈ R := by
      simp [ZFSet.mem_range]
    dsimp only at h
    exact Set.ext fun a ↦ (aux S a).symm.trans (h.symm ▸ aux T a)

theorem mem_code (S : Set α) (a : α) : e a ∈ code e S ↔ a ∈ S := by
  change e a ∈ ZFSet.range (fun b : S ↦ e b) ↔ _
  simp [ZFSet.mem_range]

theorem of_mem_code {S : Set α} {p : ZFSet.{0}} (hp : p ∈ code e S) :
    ∃ a ∈ S, e a = p := by
  obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hp
  exact ⟨a, a.property, rfl⟩

theorem forall_code (S : Set α) (P : ZFSet.{0} → Prop) :
    (∀ p ∈ code e S, P p) ↔ ∀ a ∈ S, P (e a) := by
  refine ⟨fun h a ha ↦ h _ ((mem_code e S a).mpr ha), fun h p hp ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
  exact h a ha

theorem exists_code (S : Set α) (P : ZFSet.{0} → Prop) :
    (∃ p ∈ code e S, P p) ↔ ∃ a ∈ S, P (e a) := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
    exact ⟨a, ha, h⟩
  · rintro ⟨a, ha, h⟩
    exact ⟨_, (mem_code e S a).mpr ha, h⟩

theorem code_subset (S T : Set α) : code e S ⊆ code e T ↔ S ⊆ T := by
  change (∀ p ∈ code e S, p ∈ code e T) ↔ _
  simp only [forall_code, mem_code, Set.subset_def]

theorem decode {S : Set α} {Y : ZFSet.{0}} (h : Y ⊆ code e S) :
    ∃ R ⊆ S, code e R = Y := by
  refine ⟨{a | e a ∈ Y}, fun a ha ↦ (mem_code e S a).mp (h ha), ZFSet.ext fun p ↦ ?_⟩
  constructor
  · intro hp
    obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
    exact ha
  · intro hp
    obtain ⟨a, _, rfl⟩ := of_mem_code e (h hp)
    exact (mem_code e _ a).mpr hp

theorem forall_subcode (S : Set α) (P : ZFSet.{0} → Prop) :
    (∀ p, p ⊆ code e S → P p) ↔ ∀ R ⊆ S, P (code e R) := by
  refine ⟨fun h R hr ↦ h _ ((code_subset e _ _).mpr hr), fun h p hp ↦ ?_⟩
  obtain ⟨R, hr, rfl⟩ := decode e hp
  exact h R hr

theorem exists_subcode (S : Set α) (P : ZFSet.{0} → Prop) :
    (∃ p, p ⊆ code e S ∧ P p) ↔ ∃ R ⊆ S, P (code e R) := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨R, hr, rfl⟩ := decode e hp
    exact ⟨R, hr, h⟩
  · rintro ⟨R, hr, h⟩
    exact ⟨_, (code_subset e _ _).mpr hr, h⟩

theorem card_code (S : Set α) : ZFSet.card (code e S) = #S := by
  have h := Cardinal.mk_range_eq_of_injective (f := fun a : S ↦ e a)
    (e.injective.comp Subtype.val_injective)
  rw [← ZFSet.coe_range] at h
  change Cardinal.lift.{0, 1} #(code e S) = Cardinal.lift.{1, 0} #S at h
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_lift] at h
  exact Cardinal.lift_inj.mp h

theorem countable_code (S : Set α) : IsCountableIn Set.univ (code e S) ↔ S.Countable := by
  rw [isCountableIn_univ_iff, card_code, Cardinal.mk_le_aleph0_iff, countable_coe_iff]

theorem finite_code (S : Set α) :
    (∃ n ∈ ZFSet.omega, HasInjectionIn Set.univ (code e S) n) ↔ S.Finite := by
  rw [← finite_coe_iff, ← Cardinal.lt_aleph0_iff_finite]
  have aux (n : ℕ) : ZFSet.card (zfNat.{0} n) = n := by
    rw [zfNat_eq_toZFSet, Ordinal.card_toZFSet]
    simp
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    rw [hasInjectionIn_univ_iff, card_code, aux] at h
    exact lt_of_le_of_lt h Cardinal.natCast_lt_aleph0
  · intro h
    obtain ⟨m, hm⟩ := Cardinal.lt_aleph0.mp h
    exact ⟨zfNat m, zfNat_mem_omega m, by rw [hasInjectionIn_univ_iff, card_code, aux, hm]⟩

/-- Every small Lean type can be represented by ZF sets using a well-order. -/
def points (α : Type) : α ↪ ZFSet.{0} :=
  ⟨fun a ↦ (Ordinal.typein WellOrderingRel a).toZFSet,
    Ordinal.toZFSet_injective.comp (Ordinal.typein_injective WellOrderingRel)⟩

/-- Conversely every ZF set is the image of a small Lean type. -/
theorem uncode (X : ZFSet.{0}) :
    ∃ (β : Type) (f : β ↪ ZFSet.{0}), code f Set.univ = X := by
  let u := (equivShrink X).symm
  let f : Shrink X ↪ ZFSet.{0} := ⟨fun a ↦ (u a).val, Subtype.val_injective.comp u.injective⟩
  refine ⟨_, f, ZFSet.ext fun p ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨a, _, rfl⟩ := of_mem_code f h
    exact (u a).property
  · obtain ⟨a, ha⟩ := u.surjective ⟨p, h⟩
    have : f a = p := congrArg Subtype.val ha
    exact this ▸ (mem_code f Set.univ a).mpr (Set.mem_univ _)

/-- Families satisfying the coded axioms are precisely topologies. -/
theorem topology_code (O : Set (Set α)) :
    IsTopologyIn Set.univ (code e Set.univ) (code (code e) O) ↔
      ∃ t : TopologicalSpace α, O = {U | t.IsOpen U} := by
  simp only [IsTopologyIn, forall_code, exists_code, mem_code, code_subset, subset_univ,
    mem_univ, forall_const, forall_subcode]
  constructor
  · rintro ⟨hu, _, hi, hs⟩
    refine ⟨⟨(· ∈ O), hu, ?_, ?_⟩, rfl⟩
    · intro U V hU hV
      obtain ⟨W, hW, he⟩ := hi V hV U hU
      exact (show W = U ∩ V from Set.ext he) ▸ hW
    · intro S hS
      obtain ⟨W, hW, he⟩ := hs S hS
      exact (show W = ⋃₀ S from Set.ext he) ▸ hW
  · rintro ⟨t, rfl⟩
    exact ⟨t.isOpen_univ, fun _ _ ↦ trivial,
      fun U hU V hV ↦ ⟨V ∩ U, t.isOpen_inter _ _ hV hU, fun _ ↦ Iff.rfl⟩,
      fun S hS ↦ ⟨⋃₀ S, t.isOpen_sUnion S hS, fun _ ↦ Iff.rfl⟩⟩

variable [t : TopologicalSpace α]

/-- The ZF set of all open sets for a given point coding. -/
def opensCode : ZFSet.{0} := code (code e) {U | IsOpen U}

theorem separable_code :
    SeparableIn Set.univ (code e Set.univ) (opensCode e) ↔ SeparableSpace α := by
  simp only [SeparableIn, opensCode, mem_univ, true_and, exists_subcode, subset_univ,
    countable_code, forall_code, exists_code, mem_code, mem_ofPred_eq]
  constructor
  · rintro ⟨D, hd, h⟩
    refine ⟨D, hd, dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_⟩
    obtain ⟨y, hy, hyu⟩ := h U hu ⟨x, hx, trivial⟩
    exact ⟨y, hyu, hy⟩
  · rintro ⟨D, hd, h⟩
    refine ⟨D, hd, fun U hu ⟨x, hx, _⟩ ↦ ?_⟩
    obtain ⟨y, hyu, hy⟩ := dense_iff_inter_open.mp h U hu ⟨x, hx⟩
    exact ⟨y, hy, hyu⟩

theorem gdelta_code :
    ClosedGdeltaIn Set.univ (code e Set.univ) (opensCode e) ↔
      ∀ S : Set α, IsClosed S → IsGδ S := by
  simp only [ClosedGdeltaIn, opensCode, mem_univ, true_and, exists_subcode,
    countable_code, forall_code, mem_code, mem_ofPred_eq, forall_const]
  constructor
  · intro h S hs
    obtain ⟨F, hf, hc, he⟩ := h Sᶜ hs.isOpen_compl
    refine ⟨F, fun _ hu ↦ hf hu, hc, ?_⟩
    ext p
    simpa only [mem_compl_iff, not_not, mem_sInter] using he p
  · intro h U hu
    obtain ⟨F, hf, hc, he⟩ := h Uᶜ hu.isClosed_compl
    refine ⟨F, fun _ hv ↦ hf _ hv, hc, fun p ↦ ?_⟩
    change p ∈ Uᶜ ↔ _
    rw [he, mem_sInter]

theorem normal_code : NormalIn (code e Set.univ) (opensCode e) ↔ NormalSpace α := by
  simp only [NormalIn, opensCode, mem_univ, forall_const, forall_code, exists_code,
    mem_code, mem_ofPred_eq]
  constructor
  · intro h
    refine ⟨fun S T hs ht hd ↦ ?_⟩
    obtain ⟨A, ha, B, hb, hA, hB, hd'⟩ :=
      h Tᶜ ht.isOpen_compl Sᶜ hs.isOpen_compl (fun p ↦ or_iff_not_imp_left.mpr
        fun hp ↦ Set.disjoint_left.mp hd (not_not.mp hp))
    exact ⟨A, B, ha, hb, fun p hp ↦ (hA p).resolve_left (fun hn ↦ hn hp),
      fun p hp ↦ (hB p).resolve_left (fun hn ↦ hn hp),
      Set.disjoint_left.mpr fun p hp hq ↦ hd' p ⟨hq, hp⟩⟩
  · intro h U hu V hv hc
    obtain ⟨A, B, ha, hb, hA, hB, hd⟩ :=
      NormalSpace.normal Vᶜ Uᶜ hv.isClosed_compl hu.isClosed_compl
        (Set.disjoint_left.mpr fun p hp hq ↦ (hc p).elim hp hq)
    exact ⟨A, ha, B, hb, fun _ ↦ or_iff_not_imp_left.mpr fun hp ↦ hA hp,
      fun _ ↦ or_iff_not_imp_left.mpr fun hp ↦ hB hp, fun _ ⟨hp, hq⟩ ↦
        Set.disjoint_left.mp hd hq hp⟩

omit t in
theorem covers_code (F : Set (Set α)) :
    Covers (code e Set.univ) (code (code e) F) ↔ Set.univ ⊆ ⋃ U ∈ F, U := by
  simp only [Covers, forall_code, exists_code, mem_code, Set.subset_def, mem_iUnion₂, exists_prop]

omit t in
theorem subcover_code (F : Set (Set α)) :
    FiniteSubcoverIn Set.univ (code e Set.univ) (code (code e) F) ↔
      ∃ G ⊆ F, G.Finite ∧ Set.univ ⊆ ⋃ U ∈ G, U := by
  simp only [FiniteSubcoverIn, mem_univ, true_and, exists_subcode, finite_code, covers_code]
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦ and_comm

omit t in
/-- Pass from an unindexed subfamily to a finite set of indices of the original cover. -/
theorem finite_indices {ι : Type} {U : ι → Set α}
    (h : ∃ G ⊆ Set.range U, G.Finite ∧ Set.univ ⊆ ⋃ V ∈ G, V) :
    ∃ I : Finset ι, Set.univ ⊆ ⋃ i ∈ I, U i := by
  obtain ⟨G, hg, hfin, hc⟩ := h
  choose f hf using fun V : G ↦ hg V.property
  have : Finite G := hfin
  obtain ⟨I, hI⟩ := (Set.finite_range f).exists_finset_coe
  refine ⟨I, fun p hp ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := mem_iUnion₂.mp (hc hp)
  have hi : f ⟨V, hv⟩ ∈ (I : Set ι) := hI.symm ▸ Set.mem_range_self _
  exact mem_iUnion₂.mpr ⟨f ⟨V, hv⟩, hi, by rw [hf]; exact hx⟩

theorem compact_code :
    CompactIn Set.univ (code e Set.univ) (opensCode e) false ↔ CompactSpace α := by
  simp only [CompactIn, opensCode, mem_univ, forall_const, and_imp, forall_subcode, covers_code,
    subcover_code, Bool.false_eq_true, ite_false, ← isCompact_univ_iff]
  constructor
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U hu hc
    apply finite_indices
    refine h (Set.range U) ?_ (by simpa using hc)
    rintro _ ⟨i, rfl⟩
    exact hu i
  · intro h F hf hc
    exact h.elim_finite_subcover_image (c := id) (fun _ hv ↦ hf hv) hc

theorem countablyCompact_code :
    CompactIn Set.univ (code e Set.univ) (opensCode e) true ↔ CountablyCompactSpace α := by
  simp only [CompactIn, opensCode, mem_univ, forall_const, and_imp, forall_subcode, covers_code,
    countable_code, subcover_code, ite_true, ← isCountablyCompact_univ_iff]
  constructor
  · intro h
    apply isCountablyCompact_iff_countable_open_cover.mpr
    intro U hu hc
    apply finite_indices
    refine h (Set.range U) ?_ (by simpa using hc) (Set.countable_range _)
    rintro _ ⟨i, rfl⟩
    exact hu i
  · intro h F hf hc hcount
    exact h.elim_finite_subcover_image (U := id) hcount (fun _ hv ↦ hf hv) hc

theorem base_code :
    BaseIn Set.univ (code e Set.univ) (opensCode e) ↔
      PerfectlyNormalSpace α ∧ CountablyCompactSpace α := by
  have hT : IsTopologyIn Set.univ (code e Set.univ) (opensCode e) :=
    (topology_code e _).mpr ⟨t, rfl⟩
  rw [BaseIn, normal_code, gdelta_code, countablyCompact_code]
  exact ⟨fun ⟨_, hn, hg, hc⟩ ↦ ⟨{ toNormalSpace := hn, closed_gdelta := fun {_} ↦ hg _ }, hc⟩,
    fun ⟨hp, hc⟩ ↦ ⟨hT, hp.toNormalSpace, fun _ h ↦ hp.closed_gdelta h, hc⟩⟩

/-- Decode a set and its family of opens into a small topological space. -/
theorem decode_space {X T : ZFSet.{0}} (h : IsTopologyIn Set.univ X T) :
    ∃ (β : Type) (_ : TopologicalSpace β) (f : β ↪ ZFSet.{0}),
      code f Set.univ = X ∧ opensCode f = T := by
  obtain ⟨β, f, rfl⟩ := uncode X
  have hT : T ⊆ code (code f) Set.univ := by
    intro U hu
    obtain ⟨S, _, rfl⟩ := decode f (h.2.1 U hu)
    exact (mem_code _ _ _).mpr (mem_univ _)
  obtain ⟨O, _, rfl⟩ := decode (code f) hT
  obtain ⟨t, rfl⟩ := (topology_code f O).mp h
  exact ⟨β, t, f, rfl, rfl⟩

/-- Ambient faithfulness for the noncompactness problem. -/
theorem faithful4864 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [satisfies4864]
  constructor
  · rintro ⟨X, _, T, _, hb, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    obtain ⟨hp, hc⟩ := (base_code f).mp hb
    exact ⟨β, s, hp, fun h ↦ hn ((compact_code f).mpr h), hc⟩
  · rintro ⟨β, s, hp, hn, hc⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, hc⟩,
      fun h ↦ hn ((compact_code f).mp h)⟩

/-- Ambient faithfulness for compact nonseparable spaces. -/
theorem faithful4829 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rw [satisfies4829]
  constructor
  · rintro ⟨X, _, T, _, hb, hk, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    exact ⟨β, s, ((base_code f).mp hb).1, fun h ↦ hn ((separable_code f).mpr h),
      (compact_code f).mp hk⟩
  · rintro ⟨β, s, hp, hn, hk⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, inferInstance⟩,
      (compact_code f).mpr hk, fun h ↦ hn ((separable_code f).mp h)⟩

/-- Ambient faithfulness for countably compact nonseparable spaces. -/
theorem faithful4827 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4827 ↔
      OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rw [satisfies4827]
  constructor
  · rintro ⟨X, _, T, _, hb, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    obtain ⟨hp, hc⟩ := (base_code f).mp hb
    exact ⟨β, s, hp, fun h ↦ hn ((separable_code f).mpr h), hc⟩
  · rintro ⟨β, s, hp, hn, hc⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, hc⟩,
      fun h ↦ hn ((separable_code f).mp h)⟩

/-- Two positive models and a joint negative model suffice for all three certificates. -/
def certificates
    (pa : ∃ N : CTM.{0}, Satisfies N.carrier sentence4864)
    (pb : ∃ N : CTM.{0}, Satisfies N.carrier sentence4829)
    (n : ∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829) :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact ×
    IndependentOfZFC OtherPropsFrontier23T6AndNotSeparableAndCompact ×
    IndependentOfZFC OtherPropsFrontier18T6AndNotSeparableAndCountCompact :=
  (⟨⟨sentence4864, closed4864, faithful4864, pa⟩, by obtain ⟨N, h, _⟩ := n; exact ⟨N, h⟩⟩,
   ⟨⟨sentence4829, closed4829, faithful4829, pb⟩, by obtain ⟨N, _, h⟩ := n; exact ⟨N, h⟩⟩,
   ⟨⟨sentence4827, closed4827, faithful4827, by obtain ⟨N, h⟩ := pb; exact ⟨N, positive h⟩⟩,
     by
       obtain ⟨N, ha, hb⟩ := n
       exact ⟨N, fun h ↦ (cases4827 h).elim hb ha⟩⟩)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
