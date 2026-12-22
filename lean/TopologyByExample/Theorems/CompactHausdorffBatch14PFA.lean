/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.Lemma

/-!
# Dow–Juhász (2022) `PFA` bound for spaces of countable free-set number

This file formalises the proper side-condition forcing theorem of Dow and Juhász (2022) under the
Proper Forcing Axiom (`SetTheory.PFA`) and derives its cardinal bound for compact Hausdorff spaces
of countable tightness:

* `IsFreeSeq`: an `ω₁`-indexed free sequence in a topological space `X`.
* `not_countablyTightSpace_of_isFreeSeq` (ZFC): a compact space containing an `ω₁`-free sequence is
  not countably tight.
* `exists_freeSeq_of_gDelta` (ZFC): Dow–Juhász Lemma 2.2 — in a regular space, if `z ∉ Y` lies in
  the `G_δ`-closure of `Y` but outside the closure of every countable subset of `Y`, then `Y`
  contains an `ω₁`-free sequence in `X`.
* `fodor_omegaOne` (ZFC): Fodor's pressing-down lemma on `ω₁`.
* `pfa_regular_card_le_weight_pow_omega` (`PFA`): Dow–Juhász Theorem 3.2 — for every regular
  Hausdorff space `X : Type` with no `ω₁`-free sequence and topological basis `B`,
  `#X ≤ (max #B ℵ₀) ^ ℵ₀`.
* `pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum` (`PFA`, universe
  polymorphic): every compact Hausdorff countably tight space of weight at most `𝔠` has cardinality
  at most `𝔠`.

## References

* A. Dow and I. Juhász, *Spaces of countable free set number and PFA*, Proc. Amer. Math. Soc. 151
  (2023), no. 5, 2253–2260 (`arXiv:2202.00356`, 2022).
* Z. Balogh, *On compact Hausdorff spaces of countable tightness*, Proc. Amer. Math. Soc. 105
  (1989), 755–764.

This file was written by Gemini (Google's AI model) and extended by Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal Order Function TopologicalSpace
open TopologyByExample.SetTheory TopologyByExample.OrdinalCombinatorics
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

/-- Local abbreviation for the combinatorial first uncountable ordinal (`RudinDowker.Index 0`). -/
private abbrev Ord1 := OrdinalCombinatorics.OmegaOne

private local instance : OrderBot Ord1 := WellFoundedLT.toOrderBot Ord1

private lemma card_ord1 : #Ord1 = (ℵ₁ : Cardinal.{0}) := by
  simp only [Ord1, RudinDowker.cardinal_index 0, CharP.cast_eq_zero, zero_add]

/-- Helper in a regular space: every neighbourhood of `z` contains the closure of an open
neighbourhood of `z`. -/
private lemma exists_open_nhds_closure_subset {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {z : X} {U : Set X} (hU : U ∈ 𝓝 z) :
    ∃ V : Set X, IsOpen V ∧ z ∈ V ∧ closure V ⊆ U := by
  obtain ⟨K, hKz, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hU
  exact ⟨interior K, isOpen_interior, mem_of_mem_nhds (interior_mem_nhds.2 hKz),
    (closure_minimal interior_subset hKc).trans hKU⟩

/-!
## Part 1: Free sequences and ZFC lemmas
-/

/-- An `ω₁`-indexed *free sequence* in a topological space `X`: at every stage `α < ω₁`, the
closure of the initial segment `{x β | β < α}` is disjoint from the closure of the tail
`{x β | α ≤ β}`. -/
def IsFreeSeq {X : Type u} [TopologicalSpace X] (x : OrdinalCombinatorics.OmegaOne → X) : Prop :=
  ∀ α : OrdinalCombinatorics.OmegaOne, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))

/-- A compact space containing an `ω₁`-free sequence is not countably tight. -/
theorem not_countablyTightSpace_of_isFreeSeq {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {x : OrdinalCombinatorics.OmegaOne → X} (hx : IsFreeSeq x) : ¬CountablyTightSpace X := by
  intro hct
  have hne_inter : (⋂ α : Ord1, closure (x '' Ici α)).Nonempty := by
    apply IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    · intro α β
      refine ⟨max α β, ?_, ?_⟩
      · exact closure_mono <| image_mono fun γ hγ ↦
          mem_Ici.2 ((le_max_left α β).trans (mem_Ici.1 hγ))
      · exact closure_mono <| image_mono fun γ hγ ↦
          mem_Ici.2 ((le_max_right α β).trans (mem_Ici.1 hγ))
    · intro α
      exact ⟨x α, subset_closure ⟨α, mem_Ici.2 le_rfl, rfl⟩⟩
    · intro α
      exact isClosed_closure.isCompact
    · intro α
      exact isClosed_closure
  obtain ⟨z, hz⟩ := hne_inter
  have hz_range : z ∈ closure (range x) := by
    have h0 : z ∈ closure (x '' Ici (⊥ : Ord1)) := mem_iInter.1 hz ⊥
    exact closure_mono (image_subset_range x _) h0
  obtain ⟨C, hCsub, hCcnt, hzC⟩ := hct.out (range x) z hz_range
  have hidx_ex : ∀ y : C, ∃ α : Ord1, x α = y.val := fun y ↦ hCsub y.property
  choose idx hidx using hidx_ex
  have hI_cnt : (range idx).Countable := by
    have : Countable C := hCcnt.to_subtype
    exact countable_range idx
  obtain ⟨β, hβ⟩ := exists_bound_of_countable hI_cnt
  have hCsub_Iio : C ⊆ x '' Iio β := by
    intro y hy
    exact ⟨idx ⟨y, hy⟩, hβ ⟨⟨y, hy⟩, rfl⟩, hidx ⟨y, hy⟩⟩
  have hz_left : z ∈ closure (x '' Iio β) := closure_mono hCsub_Iio hzC
  have hz_right : z ∈ closure (x '' Ici β) := mem_iInter.1 hz β
  exact disjoint_left.1 (hx β) hz_left hz_right

/-- **Dow–Juhász (2022, Lemma 2.2)** (ZFC): in a regular space `X`, if `z` lies in the
`G_δ`-closure of `Y` (meets every countable intersection of open neighbourhoods of `z`) yet lies
outside the closure of every countable subset of `Y`, then `Y` contains an `ω₁`-free sequence in
`X`. -/
theorem exists_freeSeq_of_gDelta {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {z : X} {Y : Set X}
    (hGδ : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ z ∈ U n) → ((⋂ n, U n) ∩ Y).Nonempty)
    (hcnt : ∀ S ⊆ Y, S.Countable → z ∉ closure S) :
    ∃ x : OrdinalCombinatorics.OmegaOne → X, (∀ α, x α ∈ Y) ∧ IsFreeSeq x := by
  classical
  have hstep : ∀ (α : Ord1) (f : ∀ β < α, {p : X × Set X // p.1 ∈ Y ∧ IsOpen p.2 ∧ z ∈ p.2}),
      ∃ p : X × Set X, p.1 ∈ Y ∧ IsOpen p.2 ∧ z ∈ p.2 ∧
        Disjoint (closure p.2) (closure (range fun β : Iio α ↦ (f β.val β.property).val.1)) ∧
        p.1 ∈ p.2 ∧ ∀ β (hβ : β < α), p.1 ∈ (f β hβ).val.2 := by
    intro α f
    let S : Set X := range fun β : Iio α ↦ (f β.val β.property).val.1
    have hSY : S ⊆ Y := by
      rintro _ ⟨⟨β, hβ⟩, rfl⟩
      exact (f β hβ).property.1
    have hScnt : S.Countable := countable_range _
    have hzS : z ∉ closure S := hcnt S hSY hScnt
    have hopenS : (closure S)ᶜ ∈ 𝓝 z := isClosed_closure.isOpen_compl.mem_nhds hzS
    obtain ⟨V, hVo, hzV, hVcl⟩ := exists_open_nhds_closure_subset hopenS
    have hVdisj : Disjoint (closure V) (closure S) :=
      disjoint_iff_inter_eq_empty.2 <| eq_empty_iff_forall_notMem.2 fun w ⟨hw1, hw2⟩ ↦
        hVcl hw1 hw2
    have hIio_cnt : (Iio α).Countable := to_countable (Iio α)
    obtain ⟨g, hg⟩ : ∃ g : ℕ → Set X, (∀ n, IsOpen (g n) ∧ z ∈ g n) ∧
        (⋂ n, g n) ⊆ V ∩ ⋂ β : Iio α, (f β.val β.property).val.2 := by
      by_cases hne : (Iio α).Nonempty
      · obtain ⟨e, he⟩ := hIio_cnt.exists_eq_range hne
        let g : ℕ → Set X := fun n ↦
          match n with
          | 0 => V
          | k + 1 =>
            if h : e k < α then (f (e k) h).val.2 else Set.univ
        refine ⟨g, ?_, ?_⟩
        · intro n
          cases n with
          | zero => exact ⟨hVo, hzV⟩
          | succ k =>
            dsimp only [g]
            split_ifs with h
            · exact ⟨(f (e k) h).property.2.1, (f (e k) h).property.2.2⟩
            · exact ⟨isOpen_univ, mem_univ z⟩
        · intro w hw
          refine ⟨mem_iInter.1 hw 0, mem_iInter.2 fun ⟨β, hβ⟩ ↦ ?_⟩
          have hβmem : β ∈ range e := he ▸ hβ
          obtain ⟨k, hk⟩ := hβmem
          have hw' := mem_iInter.1 hw (k + 1)
          dsimp only [g] at hw'
          have hlt : e k < α := hk.symm ▸ hβ
          simp only [hlt, ↓reduceDIte] at hw'
          subst hk
          exact hw'
      · refine ⟨fun _ ↦ V, fun _ ↦ ⟨hVo, hzV⟩, fun w hw ↦ ?_⟩
        refine ⟨mem_iInter.1 hw 0, mem_iInter.2 fun ⟨β, hβ⟩ ↦ (hne ⟨β, hβ⟩).elim⟩
    obtain ⟨y, hyinter, hyY⟩ := hGδ g hg.1
    have hy' := hg.2 hyinter
    exact ⟨(y, V), hyY, hVo, hzV, hVdisj, hy'.1,
      fun β hβ ↦ mem_iInter.1 hy'.2 ⟨β, hβ⟩⟩
  let recF : Ord1 → {p : X × Set X // p.1 ∈ Y ∧ IsOpen p.2 ∧ z ∈ p.2} :=
    wellFounded_lt.fix fun α f ↦
      let h := hstep α f
      ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1⟩
  have hrec_spec (α : Ord1) :
      Disjoint (closure (recF α).val.2)
        (closure (range fun β : Iio α ↦ (recF β.val).val.1)) ∧
      (recF α).val.1 ∈ (recF α).val.2 ∧
      ∀ β < α, (recF α).val.1 ∈ (recF β).val.2 := by
    have hfix : recF α =
        ⟨(hstep α (fun β _ ↦ recF β)).choose,
         (hstep α (fun β _ ↦ recF β)).choose_spec.1,
         (hstep α (fun β _ ↦ recF β)).choose_spec.2.1,
         (hstep α (fun β _ ↦ recF β)).choose_spec.2.2.1⟩ :=
      wellFounded_lt.fix_eq _ α
    have hsp := (hstep α (fun β _ ↦ recF β)).choose_spec.2.2.2
    have hv : (recF α).val = (hstep α (fun β _ ↦ recF β)).choose := congrArg Subtype.val hfix
    rw [hv]
    exact hsp
  refine ⟨fun α ↦ (recF α).val.1, fun α ↦ (recF α).property.1, fun α ↦ ?_⟩
  have hleft : (fun γ ↦ (recF γ).val.1) '' Iio α = range (fun β : Iio α ↦ (recF β.val).val.1) := by
    ext w
    exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩, fun ⟨⟨a, ha⟩, h⟩ ↦ ⟨a, ha, h⟩⟩
  have hright : (fun γ ↦ (recF γ).val.1) '' Ici α ⊆ (recF α).val.2 := by
    rintro _ ⟨γ, hγ, rfl⟩
    rcases eq_or_lt_of_le (mem_Ici.1 hγ) with rfl | hlt
    · exact (hrec_spec α).2.1
    · exact (hrec_spec γ).2.2 α hlt
  rw [hleft]
  exact ((hrec_spec α).1.mono_left (closure_mono hright)).symm

/-!
## Part 2: Fodor's pressing-down lemma and `ω₁` indexing helpers
-/

/-- **Fodor's pressing-down lemma on `ω₁`**: every regressive function on a stationary subset of
`OrdinalCombinatorics.OmegaOne` is constant on a stationary subset. -/
theorem fodor_omegaOne {S : Set OrdinalCombinatorics.OmegaOne} (hS : IsStationary S)
    {g : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne} (hg : ∀ a ∈ S, g a < a) :
    ∃ γ : OrdinalCombinatorics.OmegaOne, IsStationary {a ∈ S | g a = γ} := by
  by_contra hno
  push Not at hno
  have hno' : ∀ γ : Ord1, ∃ C : Set Ord1, IsClub C ∧ ({a ∈ S | g a = γ} ∩ C) = ∅ := by
    intro γ
    have h := hno γ
    unfold IsStationary at h
    push Not at h
    obtain ⟨C, hC, hne⟩ := h
    exact ⟨C, hC, hne⟩
  choose C hC hdisj using hno'
  have hdiag : IsClub {a : Ord1 | ∀ γ < a, a ∈ C γ} :=
    IsClub.diag omegaOne_cof_ne_aleph0 hC
  obtain ⟨a, haS, had⟩ := hS hdiag
  have hmem : a ∈ {a_1 ∈ S | g a_1 = g a} ∩ C (g a) := ⟨⟨haS, rfl⟩, had (g a) (hg a haS)⟩
  rw [hdisj (g a)] at hmem
  exact hmem

/-- Every uncountable subset of `ω₁` admits a strictly increasing `ω₁`-enumeration. -/
theorem exists_strictMono_of_uncountable_omegaOne {E : Set OrdinalCombinatorics.OmegaOne}
    (hE : ¬E.Countable) :
    ∃ e : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne,
      StrictMono e ∧ ∀ α, e α ∈ E := by
  classical
  have hnext : ∀ (α : Ord1) (f : ∀ β < α, {a : Ord1 // a ∈ E}),
      ∃ a ∈ E, ∀ β (hβ : β < α), (f β hβ).val < a := by
    intro α f
    have hcnt : (range fun β : Iio α ↦ (f β.val β.property).val).Countable := countable_range _
    obtain ⟨b, hb⟩ := exists_bound_of_countable hcnt
    obtain ⟨a, haE, hba⟩ := (isCofinal_of_uncountable hE) b
    refine ⟨a, haE, fun β hβ ↦ lt_of_lt_of_le (hb ⟨⟨β, hβ⟩, rfl⟩) hba⟩
  let recE : Ord1 → {a : Ord1 // a ∈ E} :=
    wellFounded_lt.fix fun α f ↦
      ⟨(hnext α f).choose, (hnext α f).choose_spec.1⟩
  refine ⟨fun α ↦ (recE α).val, ?_, fun α ↦ (recE α).property⟩
  intro β α hβα
  dsimp only
  have hfix : recE α =
      ⟨(hnext α (fun γ _ ↦ recE γ)).choose, (hnext α (fun γ _ ↦ recE γ)).choose_spec.1⟩ :=
    wellFounded_lt.fix_eq _ α
  have hval : (recE α).val = (hnext α (fun γ _ ↦ recE γ)).choose := congrArg Subtype.val hfix
  rw [hval]
  exact (hnext α (fun γ _ ↦ recE γ)).choose_spec.2 β hβα

/-- Strictly separated even/odd indices on `Ord1`, constructed purely by recursion using
`exists_bound_of_countable` so that `α < β → oddO α < evenO β` and `α ≤ β → evenO α < oddO β`. -/
private def evenO : Ord1 → Ord1 :=
  wellFounded_lt.fix fun α rec ↦
    let S : Set Ord1 := range fun β : Iio α ↦ Order.succ (rec β.val β.property)
    (exists_bound_of_countable (A := S) (countable_range _)).choose

private def oddO (α : Ord1) : Ord1 :=
  Order.succ (evenO α)

private lemma oddO_lt_evenO {α β : Ord1} (h : α < β) : oddO α < evenO β := by
  have hfix : evenO β =
      (exists_bound_of_countable
        (A := range fun γ : Iio β ↦ Order.succ (evenO γ.val)) (countable_range _)).choose :=
    wellFounded_lt.fix_eq _ β
  rw [hfix]
  exact (exists_bound_of_countable
    (A := range fun γ : Iio β ↦ Order.succ (evenO γ.val)) (countable_range _)).choose_spec
    ⟨⟨α, h⟩, rfl⟩

private lemma evenO_lt_oddO {α β : Ord1} (h : α ≤ β) : evenO α < oddO β := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact Order.lt_succ (evenO α)
  · exact (Order.lt_succ (evenO α)).trans ((oddO_lt_evenO hlt).trans (Order.lt_succ (evenO β)))

/-!
## Part 3: Dow–Juhász (2022, Theorem 3.1) — side-condition proper forcing in `Type 0`
-/

section DowJuhaszPoset


variable {X : Type u} [TopologicalSpace X] {Y : Type}

/-- Immediate successors of a finite sequence `t` in a tree `T ⊆ List Y`. -/
private def suc (T : Set (List Y)) (t : List Y) : Set Y :=
  {y | t ++ [y] ∈ T}

/-- One level-`m` pruning step of a tree `T ⊆ List Y` with respect to `𝒜`: retain only nodes
comparable (by prefix) to some length-`m` node of `T` whose successor set includes an element of
`𝒜`. -/
private def prune (𝒜 : Set (Set Y)) (T : Set (List Y)) (m : ℕ) : Set (List Y) :=
  {s ∈ T | ∃ t ∈ T, t.length = m ∧ (∃ A ∈ 𝒜, A ⊆ suc T t) ∧ (t <+: s ∨ s <+: t)}

private lemma prune_subset (𝒜 : Set (Set Y)) (T : Set (List Y)) (m : ℕ) :
    prune 𝒜 T m ⊆ T := fun _ h ↦ h.1

private lemma suc_prune_eq {𝒜 : Set (Set Y)} {T : Set (List Y)} {m : ℕ} {t : List Y}
    (ht : t ∈ prune 𝒜 T m) (hm : m ≤ t.length) :
    suc (prune 𝒜 T m) t = suc T t := by
  ext y
  constructor
  · exact fun hy ↦ hy.1
  · intro hy
    refine ⟨hy, ?_⟩
    obtain ⟨u, huT, hulen, huA, hcomp⟩ := ht.2
    have hu_pref : u <+: t := by
      rcases hcomp with h | h
      · exact h
      · have hle : t.length ≤ u.length := h.length_le
        have heq : t.length = u.length := le_antisymm hle (hulen ▸ hm)
        exact (h.eq_of_length heq) ▸ List.prefix_refl t
    exact ⟨u, huT, hulen, huA, Or.inl (hu_pref.trans (List.prefix_append t [y]))⟩

private lemma suc_prune_has_mem {𝒜 : Set (Set Y)} {T : Set (List Y)} {m : ℕ} {t : List Y}
    (ht : t ∈ prune 𝒜 T m) (hm : t.length = m) :
    ∃ A ∈ 𝒜, A ⊆ suc (prune 𝒜 T m) t := by
  rw [suc_prune_eq ht hm.ge]
  obtain ⟨u, _, hulen, huA, hcomp⟩ := ht.2
  have hut : u = t := by
    rcases hcomp with h | h
    · exact h.eq_of_length (hulen.trans hm.symm)
    · exact (h.eq_of_length (hm.trans hulen.symm)).symm
  exact hut ▸ huA

/-- Pruning from top level `k` down to `k - i` (`i = 0` gives `T`, `i = k + 1` prunes levels
`k, k - 1, ..., 0`). -/
private def pruneTop (𝒜 : Set (Set Y)) (T : Set (List Y)) (k : ℕ) : ℕ → Set (List Y)
  | 0 => T
  | i + 1 => prune 𝒜 (pruneTop 𝒜 T k i) (k - i)

private lemma pruneTop_subset (𝒜 : Set (Set Y)) (T : Set (List Y)) (k : ℕ) :
    ∀ i, pruneTop 𝒜 T k i ⊆ T
  | 0 => Subset.rfl
  | i + 1 => (prune_subset 𝒜 _ _).trans (pruneTop_subset 𝒜 T k i)

private lemma pruneTop_suc_has_mem {𝒜 : Set (Set Y)} {T : Set (List Y)} {k : ℕ} :
    ∀ i ≤ k + 1, ∀ t ∈ pruneTop 𝒜 T k i, k + 1 - i ≤ t.length → t.length ≤ k →
      ∃ A ∈ 𝒜, A ⊆ suc (pruneTop 𝒜 T k i) t
  | 0, _, _, _, hge, hle => by omega
  | i + 1, hi, t, ht, hge, hle => by
    rcases eq_or_lt_of_le hge with heq | hlt
    · exact suc_prune_has_mem ht (by omega)
    · have hsub := suc_prune_eq (m := k - i) ht (by omega)
      rw [pruneTop, hsub]
      exact pruneTop_suc_has_mem i (by omega) t ht.1 (by omega) hle

/-- Non-nested inductive model type in `Type 0` representing countable side-condition models with
strictly well-founded sub-model membership `ltModel`. -/
private inductive RawModel (Y : Type) : Type
  | empty : RawModel Y
  | mk (pts : Set Y)
       (fams : Set (Set Y))
       (trees : Set (Set (List Y)))
       (ord : Ord1)
       (sub : ℕ → RawModel Y) : RawModel Y

private def RawModel.pts : RawModel Y → Set Y
  | .empty => ∅
  | .mk pts _ _ _ _ => pts

private def RawModel.fams : RawModel Y → Set (Set Y)
  | .empty => ∅
  | .mk _ fams _ _ _ => fams

private def RawModel.trees : RawModel Y → Set (Set (List Y))
  | .empty => ∅
  | .mk _ _ trees _ _ => trees

private def RawModel.ord : RawModel Y → Ord1
  | .empty => ⊥
  | .mk _ _ _ ord _ => ord

private def RawModel.sub : RawModel Y → ℕ → RawModel Y
  | .empty => fun _ ↦ .empty
  | .mk _ _ _ _ sub => sub

/-- Strict sub-model relation `M ≺ N`: `M` is non-empty and appears in the countable enumeration
`N.sub`. -/
private def ltModel (M : RawModel Y) : RawModel Y → Prop
  | .empty => False
  | .mk _ _ _ _ sub => M ≠ .empty ∧ ∃ i : ℕ, sub i = M

private lemma wellFounded_ltModel : WellFounded (ltModel (Y := Y)) := by
  refine ⟨fun M ↦ ?_⟩
  induction M with
  | empty => exact Acc.intro RawModel.empty fun _ h ↦ h.elim
  | mk pts fams trees ord sub ih =>
    exact Acc.intro _ fun K ⟨_, i, hi⟩ ↦ hi ▸ ih i

private lemma ltModel_irrefl (M : RawModel Y) : ¬ltModel M M :=
  (wellFounded_ltModel.irrefl).irrefl M

private lemma ltModel_asymm {M N : RawModel Y} (h : ltModel M N) : ¬ltModel N M :=
  (wellFounded_ltModel.asymm).asymm M N h

/-- Countably many samples for each finite subfamily suffice to construct a side
condition. The original Dow–Juhász application takes all points of each countable
member. In the filter application, tightness supplies the samples. -/
def samples {Y : Type} (pick : Set (Set Y) → Set Y) (B : Set (Set Y)) : Set Y :=
  ⋃ C ∈ {C | C.Finite ∧ C ⊆ B}, pick C

private lemma sample_stage {Y : Type} {pick : Set (Set Y) → Set Y}
    {B : ℕ → Set (Set Y)} (hm : Monotone B) {y : Y} (hy : y ∈ samples pick (⋃ n, B n)) :
    ∃ n, ∀ B' : Set (Set Y), B n ⊆ B' → y ∈ samples pick B' := by
  obtain ⟨C, ⟨hfin, hsub⟩, hc⟩ := mem_iUnion₂.mp hy
  obtain ⟨I, hI, hCI⟩ := finite_subset_iUnion hfin hsub
  obtain ⟨n, hn⟩ := hI.bddAbove
  exact ⟨n, fun _ hs ↦ mem_iUnion₂.mpr ⟨C, ⟨hfin, hCI.trans
    (iUnion₂_subset fun i hi ↦ (hm (hn hi)).trans hs)⟩, hc⟩⟩

/-- Bundled hypotheses for Dow–Juhász Theorem 3.1. The members of `𝒜` are the large subsets of `Y`,
and `cl A` is a set of points that may be used once `A` is known. In the original application
`cl A` is the preimage of the closure of `ι '' A`; a smaller set forces the points of the sequence
to satisfy further constraints. -/
structure DJData (X : Type u) [TopologicalSpace X] (Y : Type) where
  /-- The map to the space in which closures are taken. -/
  ι : Y → X
  /-- The large sets. -/
  𝒜 : Set (Set Y)
  /-- The points allowed by a large set. -/
  cl : Set Y → Set Y
  /-- Samples for a finite family of large sets. -/
  pick : Set (Set Y) → Set Y
  /-- The samples are countable. -/
  pick_countable : ∀ C, C.Finite → C ⊆ 𝒜 → (pick C).Countable
  /-- Countably many large sets allow a common point, in the closure of the samples of each. -/
  Z_nonempty : ∀ B ⊆ 𝒜, B.Countable →
    (⋂ A ∈ B, cl A ∩ ι ⁻¹' closure (ι '' (A ∩ samples pick B))).Nonempty
  /-- A neighbourhood of each point. -/
  U : Y → Set X
  /-- A large set assigned to each point. -/
  away : Y → Set Y
  /-- The neighbourhoods are open. -/
  U_open : ∀ y, IsOpen (U y)
  /-- The neighbourhoods contain their points. -/
  mem_U : ∀ y, ι y ∈ U y
  /-- The sets `away y` are large. -/
  away_mem : ∀ y, away y ∈ 𝒜
  /-- A set meeting every countable intersection of sets `cl A` contains a large set. -/
  H_has_A : ∀ H : Set Y,
    (∀ 𝒜₀ ⊆ 𝒜, 𝒜₀.Countable → (H ∩ ⋂ A ∈ 𝒜₀, cl A).Nonempty) →
    ∃ A ∈ 𝒜, A ⊆ H

namespace DJData

/-- The intersection `Z(𝒜₀) = ⋂_{A ∈ 𝒜₀} cl A`. -/
private def Z (D : DJData X Y) (𝒜₀ : Set (Set Y)) : Set Y :=
  ⋂ A ∈ 𝒜₀, D.cl A

/-- The family `ℋ` of subsets of `Y` meeting `Z(𝒜₀)` for every countable `𝒜₀ ⊆ 𝒜`. -/
private def ℋ (D : DJData X Y) : Set (Set Y) :=
  {H | ∀ 𝒜₀ ⊆ D.𝒜, 𝒜₀.Countable → (H ∩ Z D 𝒜₀).Nonempty}

private def defaultY (D : DJData X Y) : Y :=
  (D.Z_nonempty ∅ (empty_subset _) countable_empty).choose

open Classical in
private def yOfFams (D : DJData X Y) (fams : Set (Set Y)) : Y :=
  if h : fams ⊆ D.𝒜 ∧ fams.Countable then
    (D.Z_nonempty fams h.1 h.2).choose
  else
    (defaultY D)

private lemma yOfFams_sample (D : DJData X Y) {B : Set (Set Y)} (hb : B ⊆ D.𝒜)
    (hc : B.Countable) {A : Set Y} (ha : A ∈ B) :
    D.ι (yOfFams D B) ∈ closure (D.ι '' (A ∩ samples D.pick B)) := by
  unfold yOfFams
  rw [dite_eq_left_of_eq_true (eq_true (show B ⊆ D.𝒜 ∧ B.Countable from ⟨hb, hc⟩))]
  exact (mem_iInter₂.mp (D.Z_nonempty B hb hc).choose_spec A ha).2

private lemma yOfFams_mem_Z (D : DJData X Y) {B : Set (Set Y)} (hb : B ⊆ D.𝒜)
    (hc : B.Countable) : yOfFams D B ∈ Z D B := by
  unfold yOfFams
  rw [dite_eq_left_of_eq_true (eq_true (show B ⊆ D.𝒜 ∧ B.Countable from ⟨hb, hc⟩))]
  exact mem_iInter₂.mpr fun A ha ↦ (mem_iInter₂.mp (D.Z_nonempty B hb hc).choose_spec A ha).1

private def IsSuitable (D : DJData X Y) : RawModel Y → Prop
  | .empty => False
  | .mk pts fams trees ord sub =>
    pts.Countable ∧
    fams.Countable ∧
    fams ⊆ D.𝒜 ∧
    trees.Countable ∧
    samples D.pick fams ⊆ pts ∧
    (∀ y ∈ pts, D.away y ∈ fams) ∧
    (∀ T ∈ trees, ∀ m : ℕ, prune D.𝒜 T m ∈ trees) ∧
    (∀ T ∈ trees, ∀ t : List Y, (∀ y ∈ t, y ∈ pts) →
      yOfFams D fams ∈ suc T t → suc T t ∈ (ℋ D)) ∧
    (∀ T ∈ trees, ∀ t : List Y, (∀ y ∈ t, y ∈ pts) →
      (∃ A ∈ D.𝒜, A ⊆ suc T t) → (∃ A ∈ fams, A ⊆ suc T t)) ∧
    (∀ i, sub i ≠ .empty →
      IsSuitable D (sub i) ∧
      (sub i).pts ⊆ pts ∧
      yOfFams D (sub i).fams ∈ pts ∧
      (sub i).fams ⊆ fams ∧
      (sub i).trees ⊆ trees ∧
      (sub i).ord < ord ∧
      ∀ j, (sub i).sub j ≠ .empty → ∃ l, sub l = (sub i).sub j)

/-- The type of suitable countable side-condition models in `Type 0`. -/
private abbrev SModel (D : DJData X Y) : Type := {M : RawModel Y // IsSuitable D M}

private def yOf (D : DJData X Y) (M : (SModel D)) : Y := yOfFams D M.val.fams

private lemma SModel.ne_empty {D : DJData X Y} (M : (SModel D)) : M.val ≠ RawModel.empty := by
  intro h
  have hs := M.property
  rw [h, IsSuitable] at hs
  exact hs

private lemma SModel.pts_countable {D : DJData X Y} (M : (SModel D)) : M.val.pts.Countable := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ => have hs := M.property; rw [h, IsSuitable] at hs; exact hs.1

private lemma SModel.fams_countable {D : DJData X Y} (M : (SModel D)) : M.val.fams.Countable := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ => have hs := M.property; rw [h, IsSuitable] at hs; exact hs.2.1

private lemma SModel.fams_sub {D : DJData X Y} (M : (SModel D)) : M.val.fams ⊆ D.𝒜 := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ => have hs := M.property; rw [h, IsSuitable] at hs; exact hs.2.2.1

private lemma SModel.trees_countable {D : DJData X Y} (M : (SModel D)) : M.val.trees.Countable := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ => have hs := M.property; rw [h, IsSuitable] at hs; exact hs.2.2.2.1

private lemma yOf_mem_Z (D : DJData X Y) (M : (SModel D)) : yOf D M ∈ Z D M.val.fams :=
  D.yOfFams_mem_Z (SModel.fams_sub M) (SModel.fams_countable M)

private lemma SModel.fams_pts {D : DJData X Y} (M : (SModel D)) :
    samples D.pick M.val.fams ⊆ M.val.pts := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ =>
    have hs := M.property; rw [h, IsSuitable] at hs
    exact hs.2.2.2.2.1

private lemma SModel.closed_away {D : DJData X Y} (M : (SModel D)) {y : Y} (hy : y ∈ M.val.pts) :
    D.away y ∈ M.val.fams := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ =>
    have hs := M.property; rw [h, IsSuitable] at hs
    exact hs.2.2.2.2.2.1 y (by simpa only [RawModel.pts, h] using hy)

private lemma SModel.closed_prune {D : DJData X Y} (M : (SModel D)) {T : Set (List Y)}
    (hT : T ∈ M.val.trees)
    (m : ℕ) : prune D.𝒜 T m ∈ M.val.trees := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ =>
    have hs := M.property; rw [h, IsSuitable] at hs
    exact hs.2.2.2.2.2.2.1 T (by simpa only [RawModel.trees, h] using hT) m

private lemma SModel.closed_pruneTop {D : DJData X Y} (M : (SModel D)) {T : Set (List Y)}
    (hT : T ∈ M.val.trees)
    (k : ℕ) : ∀ i, pruneTop D.𝒜 T k i ∈ M.val.trees
  | 0 => hT
  | i + 1 => SModel.closed_prune M (SModel.closed_pruneTop M hT k i) (k - i)

private lemma SModel.closed_claim {D : DJData X Y} (M : (SModel D)) {T : Set (List Y)}
    (hT : T ∈ M.val.trees)
    {t : List Y} (ht : ∀ y ∈ t, y ∈ M.val.pts) (hy : yOf D M ∈ suc T t) :
    suc T t ∈ (ℋ D) := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ =>
    have hs := M.property; rw [h, IsSuitable] at hs
    exact hs.2.2.2.2.2.2.2.1 T (by simpa only [RawModel.trees, h] using hT) t
      (by simpa only [RawModel.pts, h] using ht) (by simpa only [yOf, RawModel.fams, h] using hy)

private lemma SModel.closed_hatA {D : DJData X Y} (M : (SModel D)) {T : Set (List Y)}
    (hT : T ∈ M.val.trees)
    {t : List Y} (ht : ∀ y ∈ t, y ∈ M.val.pts) (hA : ∃ A ∈ D.𝒜, A ⊆ suc T t) :
    ∃ A ∈ M.val.fams, A ⊆ suc T t := by
  cases h : M.val with
  | empty => exact (SModel.ne_empty M h).elim
  | mk _ _ _ _ _ =>
    have hs := M.property; rw [h, IsSuitable] at hs
    exact hs.2.2.2.2.2.2.2.2.1 T (by simpa only [RawModel.trees, h] using hT) t
      (by simpa only [RawModel.pts, h] using ht) hA

/-- Strict order on `(SModel D)`. -/
private def ltS {D : DJData X Y} (M N : (SModel D)) : Prop := ltModel M.val N.val

private lemma ltS_irrefl {D : DJData X Y} (M : (SModel D)) : ¬ltS M M := ltModel_irrefl M.val

private lemma ltS_asymm {D : DJData X Y} {M N : (SModel D)} (h : ltS M N) : ¬ltS N M :=
  ltModel_asymm h

private lemma ltS_props {D : DJData X Y} {M N : (SModel D)} (h : ltS M N) :
    M.val.pts ⊆ N.val.pts ∧
    yOf D M ∈ N.val.pts ∧
    M.val.fams ⊆ N.val.fams ∧
    M.val.trees ⊆ N.val.trees ∧
    M.val.ord < N.val.ord ∧
    ∀ K : (SModel D), ltS K M → ltS K N := by
  cases hN : N.val with
  | empty => exact (SModel.ne_empty N hN).elim
  | mk pts fams trees ord sub =>
    have hs := N.property
    rw [hN, IsSuitable] at hs
    have hlt : M.val ≠ .empty ∧ ∃ i, sub i = M.val := by
      simpa only [ne_eq, ltS, ltModel, hN] using h
    obtain ⟨hMne, i, hi⟩ := hlt
    have hsub := hs.2.2.2.2.2.2.2.2.2 i (hi.symm ▸ hMne)
    rw [hi] at hsub
    refine ⟨hsub.2.1, hsub.2.2.1, hsub.2.2.2.1, hsub.2.2.2.2.1, hsub.2.2.2.2.2.1, ?_⟩
    intro K hKM
    cases hM : M.val with
    | empty => exact (SModel.ne_empty M hM).elim
    | mk _ _ _ _ subM =>
      have hKM' : K.val ≠ .empty ∧ ∃ j, subM j = K.val := by
        simpa only [ne_eq, ltS, ltModel, hM] using hKM
      obtain ⟨hKne, j, hj⟩ := hKM'
      have hsubM_j : M.val.sub j = K.val := by simpa only [RawModel.sub, hM] using hj
      obtain ⟨l, hl⟩ := hsub.2.2.2.2.2.2 j (hsubM_j.symm ▸ hKne)
      rw [hsubM_j] at hl
      change ltModel K.val N.val
      rw [hN, ltModel]
      exact ⟨hKne, l, hl⟩

private lemma ltS_trans {D : DJData X Y} {K M N : (SModel D)} (h1 : ltS K M) (h2 : ltS M N) :
    ltS K N :=
  (ltS_props h2).2.2.2.2.2 K h1

private lemma SModel.sub_suitable {D : DJData X Y} (M : (SModel D)) {j : ℕ}
    (hj : M.val.sub j ≠ RawModel.empty) : IsSuitable D (M.val.sub j) := by
  cases hM : M.val with
  | empty => exact (SModel.ne_empty M hM).elim
  | mk _ _ _ _ subM =>
    have hs := M.property
    rw [hM, IsSuitable] at hs
    have hj' : subM j ≠ RawModel.empty := by simpa only [ne_eq, RawModel.sub, hM] using hj
    simpa only [RawModel.sub] using (hs.2.2.2.2.2.2.2.2.2 j hj').1

private lemma SModel.sub_ltS {D : DJData X Y} (M : (SModel D)) {j : ℕ}
    (hj : M.val.sub j ≠ RawModel.empty) : ltS ⟨M.val.sub j, SModel.sub_suitable M hj⟩ M := by
  rcases M with ⟨Mval, hMsuit⟩
  cases Mval with
  | empty => exact hMsuit.elim
  | mk _ _ _ _ subM => exact ⟨hj, j, rfl⟩

private lemma wellFounded_ltS (D : DJData X Y) : WellFounded (ltS (D := D)) :=
  InvImage.wf Subtype.val wellFounded_ltModel

/-- When `M ≺ N`, `y(N)` lies in `cl (away (y(M)))` and in `closure (ι '' away (y(M)))`. -/
private lemma yOf_mem_closure_away {D : DJData X Y} {M N : (SModel D)} (h : ltS M N) :
    yOf D N ∈ D.cl (D.away (yOf D M)) ∧
      D.ι (yOf D N) ∈ closure (D.ι '' D.away (yOf D M)) := by
  have hyM : yOf D M ∈ N.val.pts := (ltS_props h).2.1
  have hAM : D.away (yOf D M) ∈ N.val.fams := SModel.closed_away N hyM
  have hyZ := yOf_mem_Z D N
  exact ⟨mem_iInter₂.1 hyZ (D.away (yOf D M)) hAM, closure_mono (image_mono inter_subset_left)
    (D.yOfFams_sample (SModel.fams_sub N) (SModel.fams_countable N) hAM)⟩

/-- Enumerate any countable set of suitable models as `ℕ → RawModel Y` (using `.empty` if empty). -/
private lemma exists_raw_enum {D : DJData X Y} {B : Set (SModel D)} (hB : B.Countable) :
    ∃ f : ℕ → RawModel Y,
      (∀ i, f i ≠ .empty → ∃ M ∈ B, M.val = f i) ∧
      (∀ M : (SModel D), (∃ i, f i = M.val) ↔ M ∈ B) := by
  by_cases hne : B.Nonempty
  · obtain ⟨e, he⟩ := hB.exists_eq_range hne
    refine ⟨fun i ↦ (e i).val, ?_, ?_⟩
    · intro i _
      exact ⟨e i, he ▸ mem_range_self i, rfl⟩
    · intro M
      constructor
      · rintro ⟨i, hi⟩
        have hEq : e i = M := Subtype.ext hi
        exact hEq ▸ (he ▸ mem_range_self i)
      · intro hMB
        have hMmem : M ∈ range e := he ▸ hMB
        obtain ⟨i, hi⟩ := hMmem
        exact ⟨i, congrArg Subtype.val hi⟩
  · refine ⟨fun _ ↦ .empty, fun _ h ↦ (h rfl).elim, fun M ↦ ?_⟩
    constructor
    · rintro ⟨_, hi⟩
      exact (SModel.ne_empty M hi.symm).elim
    · intro hMB
      exact (hne ⟨M, hMB⟩).elim

open Classical in
/-- One closure step for building a `SuitableModel` from countable `(pts, fams, trees)`. -/
private def closeStep (D : DJData X Y) (st : Set Y × Set (Set Y) × Set (Set (List Y))) :
    Set Y × Set (Set Y) × Set (Set (List Y)) :=
  let pts := st.1
  let fams := st.2.1
  let trees := st.2.2
  let trees' := trees ∪ ⋃ T ∈ trees, ⋃ m : ℕ, {prune D.𝒜 T m}
  let pts' := pts ∪ samples D.pick fams
  let badWitness (T : Set (List Y)) (t : List Y) : Set (Set Y) :=
    if h : ∃ 𝒜₀ ⊆ D.𝒜, 𝒜₀.Countable ∧ (suc T t ∩ Z D 𝒜₀ = ∅) then h.choose else ∅
  let hatWitness (T : Set (List Y)) (t : List Y) : Set (Set Y) :=
    if h : ∃ A ∈ D.𝒜, A ⊆ suc T t then {h.choose} else ∅
  let fams' :=
    fams ∪ (D.away '' pts) ∪
    (⋃ T ∈ trees, ⋃ t ∈ {t : List Y | ∀ y ∈ t, y ∈ pts},
      badWitness T t ∪ hatWitness T t)
  (pts', fams', trees')

private lemma countable_lists_in {S : Set Y} (hS : S.Countable) :
    {t : List Y | ∀ y ∈ t, y ∈ S}.Countable := by
  have : Countable S := hS.to_subtype
  have hsub : {t : List Y | ∀ y ∈ t, y ∈ S} ⊆ range (List.map (Subtype.val : S → Y)) := by
    intro t ht
    induction t with
    | nil => exact ⟨[], rfl⟩
    | cons a as ih =>
      obtain ⟨l, hl⟩ := ih fun y hy ↦ ht y (List.mem_cons_of_mem a hy)
      exact ⟨⟨a, ht a (List.mem_cons_self ..)⟩ :: l, by simp only [List.map_cons, hl]⟩
  exact (countable_range _).mono hsub

private lemma closeStep_props (D : DJData X Y) (st : Set Y × Set (Set Y) × Set (Set (List Y)))
    (h1 : st.1.Countable) (h2 : st.2.1.Countable) (h3 : st.2.1 ⊆ D.𝒜) (h4 : st.2.2.Countable) :
    st.1 ⊆ (closeStep D st).1 ∧ st.2.1 ⊆ (closeStep D st).2.1 ∧ st.2.2 ⊆ (closeStep D st).2.2 ∧
    (closeStep D st).1.Countable ∧ (closeStep D st).2.1.Countable ∧
    (closeStep D st).2.1 ⊆ D.𝒜 ∧ (closeStep D st).2.2.Countable := by
  dsimp only [closeStep]
  refine ⟨subset_union_left, subset_union_left.trans subset_union_left, subset_union_left,
    ?_, ?_, ?_, ?_⟩
  · exact h1.union ((countable_ofPred_finite_subset h2).biUnion fun C hC ↦
      D.pick_countable C hC.1 (hC.2.trans h3))
  · refine (h2.union (h1.image _)).union ?_
    refine h4.biUnion fun T _ ↦ (countable_lists_in h1).biUnion fun t _ ↦ ?_
    apply Set.Countable.union
    · split_ifs with h
      · exact h.choose_spec.2.1
      · exact countable_empty
    · split_ifs with h
      · exact countable_singleton _
      · exact countable_empty
  · refine union_subset (union_subset h3 ?_) ?_
    · rintro _ ⟨y, _, rfl⟩; exact D.away_mem y
    · refine iUnion₂_subset fun T _ ↦ iUnion₂_subset fun t _ ↦ union_subset ?_ ?_
      · split_ifs with h
        · exact h.choose_spec.1
        · exact empty_subset _
      · split_ifs with h
        · exact singleton_subset_iff.2 h.choose_spec.1
        · exact empty_subset _
  · exact h4.union (h4.biUnion fun _ _ ↦ countable_iUnion fun _ ↦ countable_singleton _)

/-- Closure lemma: given countable seed sets `(pts₀, fams₀, trees₀)`, a countable ordinal `ord₀`,
and a countable downward-closed set `B₀` of suitable models, there is a suitable model `N`
containing all seed data with `M ≺ N` for all `M ∈ B₀` and `ord₀ < N.ord`. -/
private lemma exists_suitable_above (D : DJData X Y)
    {pts₀ : Set Y} {fams₀ : Set (Set Y)} {trees₀ : Set (Set (List Y))}
    (hpts₀ : pts₀.Countable) (hfams₀ : fams₀.Countable) (hfams₀_sub : fams₀ ⊆ D.𝒜)
    (htrees₀ : trees₀.Countable) (ord₀ : Ord1)
    {B₀ : Set (SModel D)} (hB₀_cnt : B₀.Countable)
    (hB₀_down : ∀ M ∈ B₀, ∀ K : (SModel D), ltS K M → K ∈ B₀) :
    ∃ N : (SModel D),
      pts₀ ⊆ N.val.pts ∧ fams₀ ⊆ N.val.fams ∧ trees₀ ⊆ N.val.trees ∧
      ord₀ < N.val.ord ∧ (∀ M : (SModel D), ltS M N ↔ M ∈ B₀) := by
  let pts1 : Set Y := pts₀ ∪ (⋃ M ∈ B₀, M.val.pts ∪ {yOf D M})
  let fams1 : Set (Set Y) := fams₀ ∪ (⋃ M ∈ B₀, M.val.fams)
  let trees1 : Set (Set (List Y)) := trees₀ ∪ (⋃ M ∈ B₀, M.val.trees)
  have hpts1 : pts1.Countable :=
    hpts₀.union (hB₀_cnt.biUnion fun M _ ↦ (SModel.pts_countable M).union (countable_singleton _))
  have hfams1 : fams1.Countable :=
    hfams₀.union (hB₀_cnt.biUnion fun M _ ↦ SModel.fams_countable M)
  have hfams1_sub : fams1 ⊆ D.𝒜 :=
    union_subset hfams₀_sub (iUnion₂_subset fun M _ ↦ SModel.fams_sub M)
  have htrees1 : trees1.Countable :=
    htrees₀.union (hB₀_cnt.biUnion fun M _ ↦ SModel.trees_countable M)
  have hord_cnt : ({ord₀} ∪ (fun M : (SModel D) ↦ M.val.ord) '' B₀).Countable :=
    (countable_singleton _).union (hB₀_cnt.image _)
  obtain ⟨ord1, hord1⟩ := exists_bound_of_countable hord_cnt
  have hord₀ : ord₀ < ord1 := hord1 (Or.inl rfl)
  have hordB : ∀ M ∈ B₀, M.val.ord < ord1 := fun M hM ↦ hord1 (Or.inr ⟨M, hM, rfl⟩)
  let seq : ℕ → Set Y × Set (Set Y) × Set (Set (List Y)) :=
    Nat.rec (pts1, fams1, trees1) fun _ st ↦ closeStep D st
  have hseq_ok : ∀ n, (seq n).1.Countable ∧ (seq n).2.1.Countable ∧
      (seq n).2.1 ⊆ D.𝒜 ∧ (seq n).2.2.Countable := by
    intro n
    induction n with
    | zero => exact ⟨hpts1, hfams1, hfams1_sub, htrees1⟩
    | succ n ih =>
      have h := closeStep_props D (seq n) ih.1 ih.2.1 ih.2.2.1 ih.2.2.2
      exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩
  have hseq_mono : ∀ n, (seq n).1 ⊆ (seq (n + 1)).1 ∧
      (seq n).2.1 ⊆ (seq (n + 1)).2.1 ∧ (seq n).2.2 ⊆ (seq (n + 1)).2.2 := fun n ↦ by
    have h := closeStep_props D (seq n) (hseq_ok n).1 (hseq_ok n).2.1 (hseq_ok n).2.2.1
      (hseq_ok n).2.2.2
    exact ⟨h.1, h.2.1, h.2.2.1⟩
  have hseq_mono_le : ∀ {m n}, m ≤ n → (seq m).1 ⊆ (seq n).1 ∧
      (seq m).2.1 ⊆ (seq n).2.1 ∧ (seq m).2.2 ⊆ (seq n).2.2 := by
    intro m n hmn
    induction hmn with
    | refl => exact ⟨Subset.rfl, Subset.rfl, Subset.rfl⟩
    | step _ ih =>
      exact ⟨ih.1.trans (hseq_mono _).1, ih.2.1.trans (hseq_mono _).2.1,
        ih.2.2.trans (hseq_mono _).2.2⟩
  let ptsU := ⋃ n, (seq n).1
  let famsU := ⋃ n, (seq n).2.1
  let treesU := ⋃ n, (seq n).2.2
  have hptsU : ptsU.Countable := countable_iUnion fun n ↦ (hseq_ok n).1
  have hfamsU : famsU.Countable := countable_iUnion fun n ↦ (hseq_ok n).2.1
  have hfamsU_sub : famsU ⊆ D.𝒜 := iUnion_subset fun n ↦ (hseq_ok n).2.2.1
  have htreesU : treesU.Countable := countable_iUnion fun n ↦ (hseq_ok n).2.2.2
  obtain ⟨subF, hsubF_ne, hsubF_iff⟩ := exists_raw_enum hB₀_cnt
  let rawN : RawModel Y := RawModel.mk ptsU famsU treesU ord1 subF
  have hfinite_pts : ∀ t : List Y, (∀ y ∈ t, y ∈ ptsU) → ∃ n, ∀ y ∈ t, y ∈ (seq n).1 := by
    intro t ht
    induction t with
    | nil => exact ⟨0, fun _ h ↦ nomatch h⟩
    | cons a as ih =>
      obtain ⟨n1, hn1⟩ := mem_iUnion.1 (ht a (List.mem_cons_self ..))
      obtain ⟨n2, hn2⟩ := ih fun y hy ↦ ht y (List.mem_cons_of_mem a hy)
      refine ⟨max n1 n2, fun y hy ↦ ?_⟩
      rcases List.mem_cons.1 hy with rfl | hy'
      · exact (hseq_mono_le (le_max_left n1 n2)).1 hn1
      · exact (hseq_mono_le (le_max_right n1 n2)).1 (hn2 y hy')
  have hN_suit : IsSuitable D rawN := by
    dsimp only [rawN, IsSuitable]
    refine ⟨hptsU, hfamsU, hfamsU_sub, htreesU, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro y hy
      obtain ⟨n, hn⟩ := sample_stage (B := fun i ↦ (seq i).2.1)
        (fun _ _ h ↦ (hseq_mono_le h).2.1) hy
      exact mem_iUnion.mpr ⟨n + 1, Or.inr (hn _ Subset.rfl)⟩
    · intro y hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨n + 1, Or.inl (Or.inr ⟨y, hn, rfl⟩)⟩
    · intro T hT m
      obtain ⟨n, hn⟩ := mem_iUnion.1 hT
      exact mem_iUnion.2 ⟨n + 1, Or.inr (mem_iUnion₂.2 ⟨T, hn, mem_iUnion.2 ⟨m, rfl⟩⟩)⟩
    · intro T hT t ht hy
      obtain ⟨n1, hn1⟩ := mem_iUnion.1 hT
      obtain ⟨n2, hn2⟩ := hfinite_pts t ht
      let n := max n1 n2
      have hTn : T ∈ (seq n).2.2 := (hseq_mono_le (le_max_left n1 n2)).2.2 hn1
      have htn : ∀ y ∈ t, y ∈ (seq n).1 := fun y hy' ↦
        (hseq_mono_le (le_max_right n1 n2)).1 (hn2 y hy')
      by_contra hnotH
      simp only [ℋ, mem_ofPred_eq, not_forall] at hnotH
      obtain ⟨𝒜₀, h𝒜₀sub, h𝒜₀cnt, h𝒜₀emp⟩ := hnotH
      have hex : ∃ 𝒜₀ ⊆ D.𝒜, 𝒜₀.Countable ∧ suc T t ∩ Z D 𝒜₀ = ∅ :=
        ⟨𝒜₀, h𝒜₀sub, h𝒜₀cnt, not_nonempty_iff_eq_empty.1 h𝒜₀emp⟩
      have hsub_fams : hex.choose ⊆ famsU := by
        intro A hA
        refine mem_iUnion.2 ⟨n + 1, Or.inr ?_⟩
        refine mem_iUnion₂.2 ⟨T, hTn, mem_iUnion₂.2 ⟨t, htn, Or.inl ?_⟩⟩
        dsimp only [closeStep]
        simp only [hex, ↓reduceDIte]
        exact hA
      have hyZ' : yOfFams D famsU ∈ Z D hex.choose :=
        mem_iInter₂.2 fun A hA ↦
          mem_iInter₂.1 (D.yOfFams_mem_Z hfamsU_sub hfamsU) A (hsub_fams hA)
      have hmem_emp : yOfFams D famsU ∈ suc T t ∩ Z D hex.choose := ⟨hy, hyZ'⟩
      rw [hex.choose_spec.2.2] at hmem_emp
      exact hmem_emp
    · intro T hT t ht hex
      obtain ⟨n1, hn1⟩ := mem_iUnion.1 hT
      obtain ⟨n2, hn2⟩ := hfinite_pts t ht
      let n := max n1 n2
      have hTn : T ∈ (seq n).2.2 := (hseq_mono_le (le_max_left n1 n2)).2.2 hn1
      have htn : ∀ y ∈ t, y ∈ (seq n).1 := fun y hy' ↦
        (hseq_mono_le (le_max_right n1 n2)).1 (hn2 y hy')
      refine ⟨hex.choose, ?_, hex.choose_spec.2⟩
      refine mem_iUnion.2 ⟨n + 1, Or.inr ?_⟩
      refine mem_iUnion₂.2 ⟨T, hTn, mem_iUnion₂.2 ⟨t, htn, Or.inr ?_⟩⟩
      dsimp only [closeStep]
      simp only [hex, ↓reduceDIte, mem_singleton_iff]
    · intro i hi
      obtain ⟨M', hM'B, hM'eq⟩ := hsubF_ne i hi
      rw [← hM'eq]
      refine ⟨M'.property, ?_, ?_, ?_, ?_, hordB M' hM'B, ?_⟩
      · intro y hy
        exact mem_iUnion.2 ⟨0, Or.inr (mem_iUnion₂.2 ⟨M', hM'B, Or.inl hy⟩)⟩
      · exact mem_iUnion.2 ⟨0, Or.inr (mem_iUnion₂.2 ⟨M', hM'B, Or.inr rfl⟩)⟩
      · intro A hA
        exact mem_iUnion.2 ⟨0, Or.inr (mem_iUnion₂.2 ⟨M', hM'B, hA⟩)⟩
      · intro T hT
        exact mem_iUnion.2 ⟨0, Or.inr (mem_iUnion₂.2 ⟨M', hM'B, hT⟩)⟩
      · intro j hj
        have hKsuit := SModel.sub_suitable M' hj
        have hltK := SModel.sub_ltS M' hj
        have hKB : ⟨M'.val.sub j, hKsuit⟩ ∈ B₀ := hB₀_down M' hM'B ⟨M'.val.sub j, hKsuit⟩ hltK
        exact (hsubF_iff ⟨M'.val.sub j, hKsuit⟩).2 hKB
  refine ⟨⟨rawN, hN_suit⟩, ?_, ?_, ?_, hord₀, ?_⟩
  · exact subset_union_left.trans (subset_iUnion (fun n ↦ (seq n).1) 0)
  · exact subset_union_left.trans (subset_iUnion (fun n ↦ (seq n).2.1) 0)
  · exact subset_union_left.trans (subset_iUnion (fun n ↦ (seq n).2.2) 0)
  · intro M
    change (M.val ≠ .empty ∧ ∃ i, subF i = M.val) ↔ M ∈ B₀
    rw [hsubF_iff M]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨SModel.ne_empty M, h⟩⟩

/-! ### The Dow–Juhász side-condition forcing poset `DJPoset D` -/

/-- A condition in Dow–Juhász's forcing poset is a finite `ltS`-chain of suitable models. -/
private def DJPoset (D : DJData X Y) : Type :=
  {p : Finset (SModel D) // ∀ M ∈ p, ∀ N ∈ p, M ≠ N → ltS M N ∨ ltS N M}

/-- The open neighbourhood `W(p, N) = ⋂ {U_{y(M)} | M ∈ p ∧ ι(y(N)) ∈ U_{y(M)}}`. -/
private def W (D : DJData X Y) (p : (DJPoset D)) (N : (SModel D)) : Set X :=
  ⋂ (M ∈ p.val) (_ : D.ι (yOf D N) ∈ D.U (yOf D M)), D.U (yOf D M)

private lemma isOpen_W (D : DJData X Y) (p : (DJPoset D)) (N : (SModel D)) : IsOpen (W D p N) := by
  classical
  refine isOpen_biInter_finset fun M _ ↦ ?_
  by_cases h : D.ι (yOf D N) ∈ D.U (yOf D M)
  · simp only [h, iInter_true, D.U_open]
  · simp only [h, iInter_of_empty, isOpen_univ]

private lemma mem_W (D : DJData X Y) (p : (DJPoset D)) (N : (SModel D)) :
    D.ι (yOf D N) ∈ W D p N :=
  mem_iInter₂.2 fun _ _ ↦ mem_iInter.2 fun h ↦ h

private lemma W_subset_U (D : DJData X Y) {p : (DJPoset D)} {N : (SModel D)} (hN : N ∈ p.val) :
    W D p N ⊆ D.U (yOf D N) := fun _ hx ↦
  mem_iInter.1 (mem_iInter₂.1 hx N hN) (D.mem_U (yOf D N))

private lemma W_anti (D : DJData X Y) {q p : (DJPoset D)} (hqp : q.val ⊆ p.val) (N : (SModel D)) :
    W D p N ⊆ W D q N := fun _ hx ↦
  mem_iInter₂.2 fun M hMq ↦ mem_iInter.2 fun hU ↦ mem_iInter.1 (mem_iInter₂.1 hx M (hqp hMq)) hU

private lemma W_subset_of_mem_W (D : DJData X Y) {q p : (DJPoset D)} {K N : (SModel D)}
    (hqp : q.val ⊆ p.val) (hK : D.ι (yOf D K) ∈ W D q N) : W D p K ⊆ W D q N := fun _ hx ↦
  mem_iInter₂.2 fun M hMq ↦ mem_iInter.2 fun hU ↦
    mem_iInter.1 (mem_iInter₂.1 hx M (hqp hMq)) (mem_iInter.1 (mem_iInter₂.1 hK M hMq) hU)

private lemma exists_min_ltS_finset {D : DJData X Y} {s : Finset (SModel D)} (hs : s.Nonempty) :
    ∃ N ∈ s, ∀ K ∈ s, ¬ltS K N := by
  have hs' : (s : Set (SModel D)).Nonempty := Finset.coe_nonempty.2 hs
  let m := (wellFounded_ltS D).min (s : Set (SModel D)) hs'
  exact ⟨m, (wellFounded_ltS D).min_mem (s : Set (SModel D)) hs',
    fun K hK ↦ (wellFounded_ltS D).not_lt_min (s := (s : Set (SModel D))) hK⟩

/-- Upward-extension forcing order on `DJPoset D`. -/
private def djLe {D : DJData X Y} (q p : DJPoset D) : Prop :=
  q.val ⊆ p.val ∧
  ∀ M ∈ p.val, M ∉ q.val → ∀ N ∈ q.val, ltS M N →
    (∀ K ∈ q.val, ltS M K → ¬ltS K N) → D.ι (yOf D M) ∈ W D q N

private instance instPreorder_DJPoset {D : DJData X Y} : Preorder (DJPoset D) where
  le := djLe
  le_refl p := ⟨Subset.rfl, fun _ hM hMn ↦ (hMn hM).elim⟩
  le_trans q p r hqp hpr := by
    classical
    refine ⟨hqp.1.trans hpr.1, fun M hMr hMq N hNq hMN hNmin ↦ ?_⟩
    by_cases hMp : M ∈ p.val
    · exact hqp.2 M hMp hMq N hNq hMN hNmin
    · have hne : (p.val.filter fun K ↦ ltS M K).Nonempty :=
        ⟨N, Finset.mem_filter.2 ⟨hqp.1 hNq, hMN⟩⟩
      obtain ⟨K, hKf, hKmin⟩ := exists_min_ltS_finset hne
      obtain ⟨hKp, hMK⟩ := Finset.mem_filter.1 hKf
      have hKmin' : ∀ L ∈ p.val, ltS M L → ¬ltS L K := fun L hLp hML ↦
        hKmin L (Finset.mem_filter.2 ⟨hLp, hML⟩)
      have hyMK : D.ι (yOf D M) ∈ W D p K := hpr.2 M hMr hMp K hKp hMK hKmin'
      by_cases hKN : K = N
      · subst hKN
        exact W_anti D hqp.1 K hyMK
      · have hKltN : ltS K N := by
          rcases p.property K hKp N (hqp.1 hNq) hKN with h | h
          · exact h
          · exact (hKmin' N (hqp.1 hNq) hMN h).elim
        have hKnq : K ∉ q.val := fun hKq ↦ hNmin K hKq hMK hKltN
        have hNminK : ∀ L ∈ q.val, ltS K L → ¬ltS L N := fun L hLq hKL hLN ↦
          hNmin L hLq (ltS_trans hMK hKL) hLN
        have hyKN : D.ι (yOf D K) ∈ W D q N := hqp.2 K hKp hKnq N hNq hKltN hNminK
        exact W_subset_of_mem_W D hqp.1 hyKN hyMK

private instance instNonempty_DJPoset {D : DJData X Y} : Nonempty (DJPoset D) :=
  ⟨⟨∅, fun _ h ↦ nomatch h⟩⟩

open Classical in
/-- Inserting a model `N` strictly above every element of `p` gives an extension `p ≤ p ∪ {N}`. -/
private def insertTop {D : DJData X Y} (p : (DJPoset D)) (N : (SModel D))
    (hN : ∀ M ∈ p.val, ltS M N) : (DJPoset D) :=
  ⟨insert N p.val, by
    intro a ha b hb hab
    rcases Finset.mem_insert.1 ha with rfl | ha' <;> rcases Finset.mem_insert.1 hb with rfl | hb'
    · exact (hab rfl).elim
    · exact Or.inr (hN b hb')
    · exact Or.inl (hN a ha')
    · exact p.property a ha' b hb' hab⟩

private lemma le_insertTop {D : DJData X Y} (p : (DJPoset D)) (N : (SModel D))
    (hN : ∀ M ∈ p.val, ltS M N) :
    p ≤ insertTop p N hN := by
  classical
  refine ⟨Finset.subset_insert N p.val, fun M hM hMp K hKp hMK _ ↦ ?_⟩
  change M ∈ insert N p.val at hM
  rcases Finset.mem_insert.1 hM with rfl | hM'
  · exact (ltS_asymm (hN K hKp) hMK).elim
  · exact (hMp hM').elim

open Classical in
/-- Given a finite chain `q : DJPoset D`, return its elements as a strictly `ltS`-increasing
list. -/
private def toSortedList {D : DJData X Y} (q : (DJPoset D)) : List (SModel D) :=
  WellFounded.fix (measure Finset.card).wf (fun s rec ↦
    if hs : s.Nonempty then
      let m := (exists_min_ltS_finset hs).choose
      let hm : m ∈ s := (exists_min_ltS_finset hs).choose_spec.1
      m :: rec (s.erase m) (Finset.card_erase_lt_of_mem hm)
    else []) q.val

open Classical in
private lemma toSortedList_aux_spec {D : DJData X Y} : ∀ (s : Finset (SModel D)),
    (∀ M ∈ s, ∀ N ∈ s, M ≠ N → ltS M N ∨ ltS N M) →
    let L := WellFounded.fix (measure Finset.card).wf (fun (s : Finset (SModel D)) rec ↦
      if hs : s.Nonempty then
        let m := (exists_min_ltS_finset hs).choose
        let hm : m ∈ s := (exists_min_ltS_finset hs).choose_spec.1
        m :: rec (s.erase m) (Finset.card_erase_lt_of_mem hm)
      else []) s
    L.length = s.card ∧ (∀ M, M ∈ L ↔ M ∈ s) ∧ L.Pairwise ltS := by
  classical
  intro s
  induction hcard : s.card using Nat.strong_induction_on generalizing s with
  | ind n ih =>
    intro hch
    rw [WellFounded.fix_eq]
    by_cases hs : s.Nonempty
    · simp only [hs, ↓reduceDIte]
      set m := (exists_min_ltS_finset hs).choose
      have hm : m ∈ s := (exists_min_ltS_finset hs).choose_spec.1
      have hm_min : ∀ K ∈ s, ¬ltS K m := (exists_min_ltS_finset hs).choose_spec.2
      have hlt : (s.erase m).card < n := hcard ▸ Finset.card_erase_lt_of_mem hm
      have hch' : ∀ M ∈ s.erase m, ∀ N ∈ s.erase m, M ≠ N → ltS M N ∨ ltS N M :=
        fun M hM N hN hne ↦ hch M (Finset.mem_of_mem_erase hM) N (Finset.mem_of_mem_erase hN) hne
      obtain ⟨hlen, hmem, hpw⟩ := ih (s.erase m).card hlt (s.erase m) rfl hch'
      refine ⟨?_, ?_, ?_⟩
      · simp only [List.length_cons, hlen, Finset.card_erase_of_mem hm]
        have hpos : 0 < s.card := Finset.card_pos.2 hs
        omega
      · intro M
        simp only [List.mem_cons, hmem, Finset.mem_erase]
        constructor
        · rintro (rfl | ⟨_, hMs⟩); exacts [hm, hMs]
        · intro hMs
          by_cases hEq : M = m
          · exact Or.inl hEq
          · exact Or.inr ⟨hEq, hMs⟩
      · refine List.pairwise_cons.2 ⟨fun K hKL ↦ ?_, hpw⟩
        have hKe := (hmem K).1 hKL
        obtain ⟨hKnm, hKs⟩ := Finset.mem_erase.1 hKe
        rcases hch m hm K hKs (Ne.symm hKnm) with h | h
        · exact h
        · exact (hm_min K hKs h).elim
    · simp only [hs, ↓reduceDIte]
      have hemp : s = ∅ := Finset.not_nonempty_iff_eq_empty.1 hs
      subst hemp
      exact ⟨hcard, fun _ ↦ by simp only [List.not_mem_nil, Finset.notMem_empty], List.Pairwise.nil⟩

private lemma toSortedList_spec {D : DJData X Y} (q : (DJPoset D)) :
    (toSortedList q).length = q.val.card ∧
    (∀ M, M ∈ toSortedList q ↔ M ∈ q.val) ∧
    (toSortedList q).Pairwise ltS :=
  toSortedList_aux_spec q.val q.property

/-- The tuple of witness points `s_q = [y(M_0), ..., y(M_k)]` of a finite chain `q`. -/
private def sOf (D : DJData X Y) (q : (DJPoset D)) : List Y :=
  (toSortedList q).map (yOf D)

open Classical in
/-- Union of two chains `p₁, p₂` when every element of `p₁` is strictly below every element of
`p₂`. -/
private def chainUnion {D : DJData X Y} (p₁ p₂ : (DJPoset D))
    (h : ∀ M ∈ p₁.val, ∀ K ∈ p₂.val, ltS M K) :
    (DJPoset D) :=
  ⟨p₁.val ∪ p₂.val, by
    intro a ha b hb hab
    rcases Finset.mem_union.1 ha with ha1 | ha2 <;> rcases Finset.mem_union.1 hb with hb1 | hb2
    · exact p₁.property a ha1 b hb1 hab
    · exact Or.inl (h a ha1 b hb2)
    · exact Or.inr (h b hb1 a ha2)
    · exact p₂.property a ha2 b hb2 hab⟩

/-- The set `E₀(D_set, p⁻, k)` of `(k + 1)`-element chains `q` strictly above `p⁻` such that
`p⁻ ∪ q ∈ D_set`. -/
private def E0 (D : DJData X Y) (D_set : Set (DJPoset D)) (pMinus : (DJPoset D)) (k : ℕ) :
    Set (DJPoset D) :=
  {q | q.val.card = k + 1 ∧ ∃ h : ∀ M ∈ pMinus.val, ∀ K ∈ q.val, ltS M K,
    chainUnion pMinus q h ∈ D_set}

/-- The top level `L₀(D_set, p⁻, k) = {s_q | q ∈ E₀}`. -/
private def L0 (D : DJData X Y) (D_set : Set (DJPoset D)) (pMinus : (DJPoset D)) (k : ℕ) :
    Set (List Y) :=
  sOf D '' E0 D D_set pMinus k

/-- The initial-segment tree `T₀(D_set, p⁻, k)` generated by `L₀`. -/
private def T0 (D : DJData X Y) (D_set : Set (DJPoset D)) (pMinus : (DJPoset D)) (k : ℕ) :
    Set (List Y) :=
  {t | ∃ s ∈ L0 D D_set pMinus k, t <+: s}

/-- Properness state maintained by Player II in the Baumgartner–Shelah game on `DJPoset D`. -/
private structure GameState (D : DJData X Y) where
  R : Set (DJPoset D)
  B : Set (SModel D)
  pts : Set Y
  fams : Set (Set Y)
  trees : Set (Set (List Y))
  ord : Ord1
  R_cnt : R.Countable
  B_cnt : B.Countable
  B_down : ∀ M ∈ B, ∀ K : (SModel D), ltS K M → K ∈ B
  R_in_B : ∀ r ∈ R, ∀ M ∈ r.val, M ∈ B
  pts_cnt : pts.Countable
  fams_cnt : fams.Countable
  fams_sub : fams ⊆ D.𝒜
  trees_cnt : trees.Countable

/-- Countability of `{K : (SModel D) | K = M ∨ ltS K M}` for any suitable model `M`. -/
private lemma countable_le_model {D : DJData X Y} (M : (SModel D)) :
    {K : (SModel D) | K = M ∨ ltS K M}.Countable := by
  change ({M} ∪ {K : (SModel D) | ltS K M}).Countable
  refine (countable_singleton M).union ?_
  have hsub : {K : (SModel D) | ltS K M} ⊆
      (Subtype.val : (SModel D) → RawModel Y) ⁻¹' range M.val.sub := by
    intro K hK
    cases hM : M.val with
    | empty => exact (SModel.ne_empty M hM).elim
    | mk _ _ _ _ subM =>
      have hK' : K.val ≠ .empty ∧ ∃ i, subM i = K.val := by simpa only [ne_eq, ltS, ltModel, hM,
          mem_ofPred_eq] using hK
      obtain ⟨_, i, hi⟩ := hK'
      exact ⟨i, by simpa only [RawModel.sub] using hi⟩
  exact ((countable_range M.val.sub).preimage Subtype.val_injective).mono hsub

open Classical in
/-- One causal step of Player II's strategy on seeing the list of cofinal sets `Ds` so far. -/
private def gameStep (D : DJData X Y) (st : (GameState D)) (Ds : List (Set (DJPoset D))) :
    (GameState D) := by
  let chainsB : Set (DJPoset D) := {p | ∀ M ∈ p.val, M ∈ st.B}
  have hchainsB_cnt : chainsB.Countable := by
    have : Countable st.B := st.B_cnt.to_subtype
    have hinj : Injective (fun p : chainsB ↦
        (p.val.val.attach.image fun M ↦ (⟨M.val, p.property M.val M.property⟩ : st.B))) := by
      intro p₁ p₂ heq
      dsimp only at heq
      apply Subtype.ext; apply Subtype.ext
      ext M
      constructor
      · intro hM
        have hmem1 : (⟨M, p₁.property M hM⟩ : st.B) ∈
            p₁.val.val.attach.image fun K ↦ (⟨K.val, p₁.property K.val K.property⟩ : st.B) :=
          Finset.mem_image.2 ⟨⟨M, hM⟩, Finset.mem_attach _ _, rfl⟩
        rw [heq] at hmem1
        obtain ⟨⟨K, hK⟩, _, hKM⟩ := Finset.mem_image.1 hmem1
        have hEqK : K = M := congrArg Subtype.val hKM
        exact hEqK ▸ hK
      · intro hM
        have hmem2 : (⟨M, p₂.property M hM⟩ : st.B) ∈
            p₂.val.val.attach.image fun K ↦ (⟨K.val, p₂.property K.val K.property⟩ : st.B) :=
          Finset.mem_image.2 ⟨⟨M, hM⟩, Finset.mem_attach _ _, rfl⟩
        rw [← heq] at hmem2
        obtain ⟨⟨K, hK⟩, _, hKM⟩ := Finset.mem_image.1 hmem2
        have hEqK : K = M := congrArg Subtype.val hKM
        exact hEqK ▸ hK
    have : Countable chainsB := hinj.countable
    exact to_countable chainsB
  let listsPts : Set (List Y) := {s : List Y | ∀ y ∈ s, y ∈ st.pts}
  have hlistsPts_cnt : listsPts.Countable := countable_lists_in st.pts_cnt
  let newTrees : Set (Set (List Y)) :=
    ⋃ D_set ∈ {x | x ∈ Ds}, ⋃ pMinus ∈ chainsB, ⋃ k : ℕ, {T0 D D_set pMinus k}
  have hDs_cnt : {x | x ∈ Ds}.Countable := (List.finite_toSet Ds).countable
  have hnewTrees_cnt : newTrees.Countable :=
    hDs_cnt.biUnion fun _ _ ↦ hchainsB_cnt.biUnion fun _ _ ↦
      countable_iUnion fun _ ↦ countable_singleton _
  let witR (D_set : Set (DJPoset D)) (pMinus : (DJPoset D)) (k : ℕ) (s : List Y) :
      Set (DJPoset D) :=
    if h : ∃ q ∈ E0 D D_set pMinus k, sOf D q = s then
      {chainUnion pMinus h.choose h.choose_spec.1.2.choose}
    else ∅
  let R' : Set (DJPoset D) :=
    st.R ∪ ⋃ D_set ∈ {x | x ∈ Ds}, ⋃ pMinus ∈ chainsB, ⋃ k : ℕ, ⋃ s ∈ listsPts,
      witR D_set pMinus k s
  have hR'_cnt : R'.Countable := by
    refine st.R_cnt.union (hDs_cnt.biUnion fun _ _ ↦ hchainsB_cnt.biUnion fun _ _ ↦
      countable_iUnion fun _ ↦ hlistsPts_cnt.biUnion fun _ _ ↦ ?_)
    dsimp only [witR]
    split_ifs
    · exact countable_singleton _
    · exact countable_empty
  let B' : Set (SModel D) :=
    st.B ∪ ⋃ r ∈ R', ⋃ M ∈ r.val, {K : (SModel D) | K = M ∨ ltS K M}
  have hB'_cnt : B'.Countable :=
    st.B_cnt.union (hR'_cnt.biUnion fun r _ ↦
      (Finset.countable_toSet r.val).biUnion fun M _ ↦ countable_le_model M)
  have hB'_down : ∀ M ∈ B', ∀ K : (SModel D), ltS K M → K ∈ B' := by
    intro M hM K hKM
    rcases hM with hMB | hMR
    · exact Or.inl (st.B_down M hMB K hKM)
    · obtain ⟨r, hr, M0, hM0r, hMM0⟩ := by
        simpa only [mem_iUnion] using hMR
      refine Or.inr (mem_iUnion₂.2 ⟨r, hr, mem_iUnion₂.2 ⟨M0, hM0r, ?_⟩⟩)
      rcases hMM0 with rfl | hlt
      · exact Or.inr hKM
      · exact Or.inr (ltS_trans hKM hlt)
  have hR'_in_B' : ∀ r ∈ R', ∀ M ∈ r.val, M ∈ B' := fun r hr M hMr ↦
    Or.inr (mem_iUnion₂.2 ⟨r, hr, mem_iUnion₂.2 ⟨M, hMr, Or.inl rfl⟩⟩)
  let pts0 : Set Y := st.pts ∪ ⋃ M ∈ B', M.val.pts ∪ {yOf D M}
  let fams0 : Set (Set Y) := st.fams ∪ ⋃ M ∈ B', M.val.fams
  let trees0 : Set (Set (List Y)) := st.trees ∪ newTrees ∪ ⋃ M ∈ B', M.val.trees
  have hpts0 : pts0.Countable :=
    st.pts_cnt.union <| hB'_cnt.biUnion fun M _ ↦
      (SModel.pts_countable M).union (countable_singleton _)
  have hfams0 : fams0.Countable :=
    st.fams_cnt.union (hB'_cnt.biUnion fun M _ ↦ SModel.fams_countable M)
  have hfams0_sub : fams0 ⊆ D.𝒜 :=
    union_subset st.fams_sub (iUnion₂_subset fun M _ ↦ SModel.fams_sub M)
  have htrees0 : trees0.Countable :=
    (st.trees_cnt.union hnewTrees_cnt).union (hB'_cnt.biUnion fun M _ ↦ SModel.trees_countable M)
  let closed := closeStep D (pts0, fams0, trees0)
  have hcl := closeStep_props D (pts0, fams0, trees0) hpts0 hfams0 hfams0_sub htrees0
  have hord_cnt : ({st.ord} ∪ (fun M : (SModel D) ↦ M.val.ord) '' B').Countable :=
    (countable_singleton _).union (hB'_cnt.image _)
  let ord' := (exists_bound_of_countable hord_cnt).choose
  exact
    { R := R'
      B := B'
      pts := closed.1
      fams := closed.2.1
      trees := closed.2.2
      ord := ord'
      R_cnt := hR'_cnt
      B_cnt := hB'_cnt
      B_down := hB'_down
      R_in_B := hR'_in_B'
      pts_cnt := hcl.2.2.2.1
      fams_cnt := hcl.2.2.2.2.1
      fams_sub := hcl.2.2.2.2.2.1
      trees_cnt := hcl.2.2.2.2.2.2 }

open Classical in
/-- Initial state of Player II's properness strategy starting at `p₀`. -/
private def initGameState (D : DJData X Y) (p₀ : (DJPoset D)) : (GameState D) := by
  let B₀ : Set (SModel D) := ⋃ M ∈ p₀.val, {K : (SModel D) | K = M ∨ ltS K M}
  have hB₀_cnt : B₀.Countable :=
    (Finset.countable_toSet p₀.val).biUnion fun M _ ↦ countable_le_model M
  have hB₀_down : ∀ M ∈ B₀, ∀ K : (SModel D), ltS K M → K ∈ B₀ := by
    intro M hM K hKM
    obtain ⟨M0, hM0, hMM0⟩ := by simpa only [B₀, mem_iUnion] using hM
    refine mem_iUnion₂.2 ⟨M0, hM0, ?_⟩
    rcases hMM0 with rfl | hlt
    · exact Or.inr hKM
    · exact Or.inr (ltS_trans hKM hlt)
  exact
    { R := {p₀}
      B := B₀
      pts := ⋃ M ∈ B₀, M.val.pts ∪ {yOf D M}
      fams := ⋃ M ∈ B₀, M.val.fams
      trees := ⋃ M ∈ B₀, M.val.trees
      ord := ⊥
      R_cnt := countable_singleton _
      B_cnt := hB₀_cnt
      B_down := hB₀_down
      R_in_B := fun r hr M hMr ↦ by
        rcases mem_singleton_iff.1 hr with rfl
        exact mem_iUnion₂.2 ⟨M, hMr, Or.inl rfl⟩
      pts_cnt := hB₀_cnt.biUnion fun M _ ↦ (SModel.pts_countable M).union (countable_singleton _)
      fams_cnt := hB₀_cnt.biUnion fun M _ ↦ SModel.fams_countable M
      fams_sub := iUnion₂_subset fun M _ ↦ SModel.fams_sub M
      trees_cnt := hB₀_cnt.biUnion fun M _ ↦ SModel.trees_countable M }

/-- Causal state-runner for Player II in the Baumgartner–Shelah properness game on `DJPoset D`. -/
private def runGame (D : DJData X Y) (p₀ : (DJPoset D)) (L : List (Set (DJPoset D))) :
    (GameState D) × List (Set (DJPoset D)) :=
  L.foldl (fun acc d ↦ let seen' := d :: acc.2; (gameStep D acc.1 seen', seen'))
    (initGameState D p₀, [])

private lemma runGame_succ (D : DJData X Y) (p₀ : (DJPoset D)) (Ds : ℕ → Set (DJPoset D)) (m : ℕ) :
    runGame D p₀ ((List.range (m + 1)).map Ds) =
    (gameStep D (runGame D p₀ ((List.range m).map Ds)).1
      (Ds m :: (runGame D p₀ ((List.range m).map Ds)).2),
     Ds m :: (runGame D p₀ ((List.range m).map Ds)).2) := by
  simp only [runGame, List.range_succ, List.map_append, List.map_singleton, List.foldl_append,
    List.foldl_cons, List.foldl_nil]

private lemma mem_runGame_seen (D : DJData X Y) (p₀ : (DJPoset D)) (Ds : ℕ → Set (DJPoset D)) :
    ∀ m j, j < m → Ds j ∈ (runGame D p₀ ((List.range m).map Ds)).2
  | 0, _, hj => by omega
  | m + 1, j, hj => by
    rw [runGame_succ]
    rcases eq_or_lt_of_le (Nat.lt_succ_iff.1 hj) with rfl | hlt
    · exact List.mem_cons_self ..
    · exact List.mem_cons_of_mem _ (mem_runGame_seen D p₀ Ds m j hlt)

private lemma gameStep_mono (D : DJData X Y) (s : (GameState D)) (L : List (Set (DJPoset D))) :
    s.R ⊆ (gameStep D s L).R ∧ s.B ⊆ (gameStep D s L).B ∧
    s.pts ⊆ (gameStep D s L).pts ∧ s.fams ⊆ (gameStep D s L).fams ∧
    s.trees ⊆ (gameStep D s L).trees := by
  dsimp only [gameStep, closeStep]
  exact ⟨subset_union_left, subset_union_left,
    subset_union_left.trans subset_union_left,
    subset_union_left.trans (subset_union_left.trans subset_union_left),
    (subset_union_left.trans subset_union_left).trans subset_union_left⟩

private lemma runGame_mono (D : DJData X Y) (p₀ : (DJPoset D)) (Ds : ℕ → Set (DJPoset D))
    {m₁ m₂ : ℕ} (hle : m₁ ≤ m₂) :
    (runGame D p₀ ((List.range m₁).map Ds)).1.R ⊆ (runGame D p₀ ((List.range m₂).map Ds)).1.R ∧
    (runGame D p₀ ((List.range m₁).map Ds)).1.B ⊆ (runGame D p₀ ((List.range m₂).map Ds)).1.B ∧
    (runGame D p₀ ((List.range m₁).map Ds)).1.pts ⊆ (runGame D p₀ ((List.range m₂).map Ds)).1.pts ∧
    (runGame D p₀ ((List.range m₁).map Ds)).1.fams ⊆
      (runGame D p₀ ((List.range m₂).map Ds)).1.fams ∧
    (runGame D p₀ ((List.range m₁).map Ds)).1.trees ⊆
      (runGame D p₀ ((List.range m₂).map Ds)).1.trees := by
  induction hle with
  | refl => exact ⟨Subset.rfl, Subset.rfl, Subset.rfl, Subset.rfl, Subset.rfl⟩
  | step _ ih =>
    rename_i m _
    rw [runGame_succ]
    have h := gameStep_mono D (runGame D p₀ ((List.range m).map Ds)).1
      (Ds m :: (runGame D p₀ ((List.range m).map Ds)).2)
    exact ⟨ih.1.trans h.1, ih.2.1.trans h.2.1, ih.2.2.1.trans h.2.2.1,
      ih.2.2.2.1.trans h.2.2.2.1, ih.2.2.2.2.trans h.2.2.2.2⟩

private lemma runGame_finset_B (D : DJData X Y) (p₀ : (DJPoset D)) (Ds : ℕ → Set (DJPoset D))
    (s : Finset (SModel D))
    (h : ∀ M ∈ s, M ∈ ⋃ m : ℕ, (runGame D p₀ ((List.range m).map Ds)).1.B) :
    ∃ m : ℕ, ∀ M ∈ s, M ∈ (runGame D p₀ ((List.range m).map Ds)).1.B := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, fun _ hM ↦ nomatch hM⟩
  | @insert a s _ ih =>
    obtain ⟨m1, hm1⟩ := mem_iUnion.1 (h a (Finset.mem_insert_self a s))
    obtain ⟨m2, hm2⟩ := ih fun M hM ↦ h M (Finset.mem_insert_of_mem hM)
    refine ⟨max m1 m2, fun M hM ↦ ?_⟩
    rcases Finset.mem_insert.1 hM with rfl | hMs
    · exact (runGame_mono D p₀ Ds (le_max_left m1 m2)).2.1 hm1
    · exact (runGame_mono D p₀ Ds (le_max_right m1 m2)).2.1 (hm2 M hMs)

private lemma runGame_list_pts (D : DJData X Y) (p₀ : (DJPoset D)) (Ds : ℕ → Set (DJPoset D))
    (t : List Y)
    (ht : ∀ y ∈ t, y ∈ ⋃ m : ℕ, (runGame D p₀ ((List.range m).map Ds)).1.pts) :
    ∃ m : ℕ, ∀ y ∈ t, y ∈ (runGame D p₀ ((List.range m).map Ds)).1.pts := by
  induction t with
  | nil => exact ⟨0, fun _ h ↦ nomatch h⟩
  | cons a as ih =>
    obtain ⟨m1, hm1⟩ := mem_iUnion.1 (ht a (List.mem_cons_self ..))
    obtain ⟨m2, hm2⟩ := ih fun y hy ↦ ht y (List.mem_cons_of_mem a hy)
    refine ⟨max m1 m2, fun y hy ↦ ?_⟩
    rcases List.mem_cons.1 hy with rfl | hy'
    · exact (runGame_mono D p₀ Ds (le_max_left m1 m2)).2.2.1 hm1
    · exact (runGame_mono D p₀ Ds (le_max_right m1 m2)).2.2.1 (hm2 y hy')

/-- Master-model construction for a play `Ds : ℕ → Set (DJPoset D)` of the properness game: builds
a single suitable model `N` strictly above `p₀` that captures all trees `T₀(Ds n, p⁻, k)` and
witnesses all `N`-internal branches inside `⋃ k, (runGame D p₀ ([Ds 0, ..., Ds k])).1.R`. -/
private lemma exists_master_model (D : DJData X Y) (p₀ : (DJPoset D))
    (Ds : ℕ → Set (DJPoset D)) :
    ∃ N : (SModel D),
      (∀ M ∈ p₀.val, ltS M N) ∧
      (∀ n (pMinus : (DJPoset D)) k, (∀ M ∈ pMinus.val, ltS M N) →
        T0 D (Ds n) pMinus k ∈ N.val.trees) ∧
      (∀ n (pMinus : (DJPoset D)) k (s : List Y),
        (∀ M ∈ pMinus.val, ltS M N) →
        (∀ y ∈ s, y ∈ N.val.pts) →
        s ∈ L0 D (Ds n) pMinus k →
        ∃ q ∈ E0 D (Ds n) pMinus k, sOf D q = s ∧
          ∃ h : ∀ M ∈ pMinus.val, ∀ K ∈ q.val, ltS M K,
            chainUnion pMinus q h ∈ Ds n ∧
            chainUnion pMinus q h ∈
              (⋃ j : ℕ, (runGame D p₀ ((List.range (j + 1)).map Ds)).1.R) ∧
            ∀ M ∈ q.val, ltS M N) := by
  classical
  let st (m : ℕ) : (GameState D) := (runGame D p₀ ((List.range m).map Ds)).1
  let seen (m : ℕ) : List (Set (DJPoset D)) := (runGame D p₀ ((List.range m).map Ds)).2
  have hst_succ (m : ℕ) : st (m + 1) = gameStep D (st m) (Ds m :: seen m) := by
    simp only [st, seen, runGame_succ]
  have hseen_mem (m j : ℕ) (hj : j < m) : Ds j ∈ seen m := mem_runGame_seen D p₀ Ds m j hj
  have hst_mono {m₁ m₂ : ℕ} (hle : m₁ ≤ m₂) := runGame_mono D p₀ Ds hle
  let RU : Set (DJPoset D) := ⋃ m, (st m).R
  let BU : Set (SModel D) := ⋃ m, (st m).B
  let ptsU : Set Y := ⋃ m, (st m).pts
  let famsU : Set (Set Y) := ⋃ m, (st m).fams
  let treesU : Set (Set (List Y)) := ⋃ m, (st m).trees
  have hRU_eq : RU = ⋃ k : ℕ, (runGame D p₀ ((List.range (k + 1)).map Ds)).1.R := by
    apply Subset.antisymm
    · refine iUnion_subset fun m ↦ ?_
      exact (hst_mono (Nat.le_succ m)).1.trans
        (subset_iUnion (fun k ↦ (runGame D p₀ ((List.range (k + 1)).map Ds)).1.R) m)
    · exact iUnion_subset fun k ↦ subset_iUnion (fun m ↦ (st m).R) (k + 1)
  have hBU_cnt : BU.Countable := countable_iUnion fun m ↦ (st m).B_cnt
  have hptsU_cnt : ptsU.Countable := countable_iUnion fun m ↦ (st m).pts_cnt
  have hfamsU_cnt : famsU.Countable := countable_iUnion fun m ↦ (st m).fams_cnt
  have hfamsU_sub : famsU ⊆ D.𝒜 := iUnion_subset fun m ↦ (st m).fams_sub
  have htreesU_cnt : treesU.Countable := countable_iUnion fun m ↦ (st m).trees_cnt
  have hBU_down : ∀ M ∈ BU, ∀ K : (SModel D), ltS K M → K ∈ BU := by
    intro M hM K hKM
    obtain ⟨m, hm⟩ := mem_iUnion.1 hM
    exact mem_iUnion.2 ⟨m, (st m).B_down M hm K hKM⟩
  have hord_cnt : ((fun M : (SModel D) ↦ M.val.ord) '' BU).Countable := hBU_cnt.image _
  obtain ⟨ordU, hordU_bound⟩ := exists_bound_of_countable hord_cnt
  have hordU : ∀ M ∈ BU, M.val.ord < ordU := fun M hM ↦ hordU_bound ⟨M, hM, rfl⟩
  obtain ⟨subU, hsubU_ne, hsubU_iff⟩ := exists_raw_enum hBU_cnt
  let rawN : RawModel Y := RawModel.mk ptsU famsU treesU ordU subU
  have hfinite_pts (t : List Y) (ht : ∀ y ∈ t, y ∈ ptsU) : ∃ m, ∀ y ∈ t, y ∈ (st m).pts :=
    runGame_list_pts D p₀ Ds t ht
  have hN_suit : IsSuitable D rawN := by
    dsimp only [rawN, IsSuitable]
    refine ⟨hptsU_cnt, hfamsU_cnt, hfamsU_sub, htreesU_cnt, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro y hy
      obtain ⟨m, hm⟩ := sample_stage (B := fun i ↦ (st i).fams)
        (fun _ _ h ↦ (hst_mono h).2.2.2.1) hy
      refine mem_iUnion.mpr ⟨m + 1, ?_⟩
      rw [hst_succ m]; dsimp only [gameStep, closeStep]
      exact Or.inr (hm _ subset_union_left)
    · intro y hy
      obtain ⟨m, hm⟩ := mem_iUnion.1 hy
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rw [hst_succ m]; dsimp only [gameStep, closeStep]
      exact Or.inl (Or.inr ⟨y, Or.inl hm, rfl⟩)
    · intro T hT k
      obtain ⟨m, hm⟩ := mem_iUnion.1 hT
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rw [hst_succ m]; dsimp only [gameStep, closeStep]
      exact Or.inr (mem_iUnion₂.2 ⟨T, Or.inl (Or.inl hm), mem_iUnion.2 ⟨k, rfl⟩⟩)
    · intro T hT t ht hy
      obtain ⟨m1, hm1⟩ := mem_iUnion.1 hT
      obtain ⟨m2, hm2⟩ := hfinite_pts t ht
      let m := max m1 m2
      have hTm : T ∈ (st m).trees := (hst_mono (le_max_left m1 m2)).2.2.2.2 hm1
      have htm : ∀ y ∈ t, y ∈ (st m).pts := fun y hy' ↦
        (hst_mono (le_max_right m1 m2)).2.2.1 (hm2 y hy')
      by_contra hnotH
      simp only [ℋ, mem_ofPred_eq, not_forall] at hnotH
      obtain ⟨𝒜₀, h𝒜₀sub, h𝒜₀cnt, h𝒜₀emp⟩ := hnotH
      have hex : ∃ 𝒜₀ ⊆ D.𝒜, 𝒜₀.Countable ∧ suc T t ∩ Z D 𝒜₀ = ∅ :=
        ⟨𝒜₀, h𝒜₀sub, h𝒜₀cnt, not_nonempty_iff_eq_empty.1 h𝒜₀emp⟩
      have hsub_fams : hex.choose ⊆ famsU := by
        intro A hA
        refine mem_iUnion.2 ⟨m + 1, ?_⟩
        rw [hst_succ m]; dsimp only [gameStep, closeStep]
        refine Or.inr (mem_iUnion₂.2 ⟨T, Or.inl (Or.inl hTm),
          mem_iUnion₂.2 ⟨t, fun y hy' ↦ Or.inl (htm y hy'), Or.inl ?_⟩⟩)
        simp only [hex, ↓reduceDIte]
        exact hA
      have hyZ' : yOfFams D famsU ∈ Z D hex.choose :=
        mem_iInter₂.2 fun A hA ↦
          mem_iInter₂.1 (yOfFams_mem_Z D hfamsU_sub hfamsU_cnt) A (hsub_fams hA)
      have hmem_emp : yOfFams D famsU ∈ suc T t ∩ Z D hex.choose := ⟨hy, hyZ'⟩
      rw [hex.choose_spec.2.2] at hmem_emp
      exact hmem_emp
    · intro T hT t ht hex
      obtain ⟨m1, hm1⟩ := mem_iUnion.1 hT
      obtain ⟨m2, hm2⟩ := hfinite_pts t ht
      let m := max m1 m2
      have hTm : T ∈ (st m).trees := (hst_mono (le_max_left m1 m2)).2.2.2.2 hm1
      have htm : ∀ y ∈ t, y ∈ (st m).pts := fun y hy' ↦
        (hst_mono (le_max_right m1 m2)).2.2.1 (hm2 y hy')
      refine ⟨hex.choose, ?_, hex.choose_spec.2⟩
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rw [hst_succ m]; dsimp only [gameStep, closeStep]
      refine Or.inr (mem_iUnion₂.2 ⟨T, Or.inl (Or.inl hTm),
        mem_iUnion₂.2 ⟨t, fun y hy' ↦ Or.inl (htm y hy'), Or.inr ?_⟩⟩)
      simp only [hex, ↓reduceDIte, mem_singleton_iff]
    · intro i hi
      obtain ⟨M', hM'B, hM'eq⟩ := hsubU_ne i hi
      rw [← hM'eq]
      obtain ⟨m, hm⟩ := mem_iUnion.1 hM'B
      refine ⟨M'.property, ?_, ?_, ?_, ?_, hordU M' hM'B, ?_⟩
      · intro y hy
        refine mem_iUnion.2 ⟨m + 1, ?_⟩
        rw [hst_succ m]; dsimp only [gameStep, closeStep]
        exact Or.inl (Or.inr (mem_iUnion₂.2 ⟨M', Or.inl hm, Or.inl hy⟩))
      · refine mem_iUnion.2 ⟨m + 1, ?_⟩
        rw [hst_succ m]; dsimp only [gameStep, closeStep]
        exact Or.inl (Or.inr (mem_iUnion₂.2 ⟨M', Or.inl hm, Or.inr rfl⟩))
      · intro A hA
        refine mem_iUnion.2 ⟨m + 1, ?_⟩
        rw [hst_succ m]; dsimp only [gameStep, closeStep]
        exact Or.inl (Or.inl (Or.inr (mem_iUnion₂.2 ⟨M', Or.inl hm, hA⟩)))
      · intro T hT
        refine mem_iUnion.2 ⟨m + 1, ?_⟩
        rw [hst_succ m]; dsimp only [gameStep, closeStep]
        exact Or.inl (Or.inr (mem_iUnion₂.2 ⟨M', Or.inl hm, hT⟩))
      · intro j hj
        have hKsuit := SModel.sub_suitable M' hj
        have hltK := SModel.sub_ltS M' hj
        have hKB : ⟨M'.val.sub j, hKsuit⟩ ∈ BU := hBU_down M' hM'B ⟨M'.val.sub j, hKsuit⟩ hltK
        exact (hsubU_iff ⟨M'.val.sub j, hKsuit⟩).2 hKB
  let N : (SModel D) := ⟨rawN, hN_suit⟩
  have hltN_iff : ∀ M : (SModel D), ltS M N ↔ M ∈ BU := fun M ↦ by
    change (M.val ≠ .empty ∧ ∃ i, subU i = M.val) ↔ M ∈ BU
    rw [hsubU_iff M]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨SModel.ne_empty M, h⟩⟩
  have hfin_B (s : Finset (SModel D)) (hs : ∀ M ∈ s, ltS M N) : ∃ m, ∀ M ∈ s, M ∈ (st m).B :=
    runGame_finset_B D p₀ Ds s fun M hM ↦ (hltN_iff M).1 (hs M hM)
  refine ⟨N, fun M hM ↦ (hltN_iff M).2 (mem_iUnion.2 ⟨0, (st 0).R_in_B p₀ rfl M hM⟩), ?_, ?_⟩
  · intro n pMinus k hpm
    obtain ⟨m1, hm1⟩ := hfin_B pMinus.val hpm
    let m0 := max m1 n
    have hm0n : n ≤ m0 := le_max_right m1 n
    have hm0B : ∀ M ∈ pMinus.val, M ∈ (st m0).B := fun M hM ↦
      (hst_mono (le_max_left m1 n)).2.1 (hm1 M hM)
    refine mem_iUnion.2 ⟨m0 + 1, ?_⟩
    rw [hst_succ m0]; dsimp only [gameStep, closeStep]
    refine Or.inl (Or.inl (Or.inr ?_))
    have hDmem : Ds n ∈ Ds m0 :: seen m0 := by
      rcases eq_or_lt_of_le hm0n with hEq | hlt
      · rw [hEq]; exact List.mem_cons_self ..
      · exact List.mem_cons_of_mem _ (hseen_mem m0 n hlt)
    exact mem_iUnion₂.2 ⟨Ds n, hDmem, mem_iUnion₂.2 ⟨pMinus, hm0B, mem_iUnion.2 ⟨k, rfl⟩⟩⟩
  · intro n pMinus k s hpm hspts hsL0
    obtain ⟨m1, hm1⟩ := hfin_B pMinus.val hpm
    obtain ⟨m2, hm2⟩ := hfinite_pts s hspts
    let m := max (max m1 n) m2
    have hm_n : n ≤ m := (le_max_right m1 n).trans (le_max_left _ m2)
    have hm_B : ∀ M ∈ pMinus.val, M ∈ (st m).B := fun M hM ↦
      (hst_mono ((le_max_left m1 n).trans (le_max_left _ m2))).2.1 (hm1 M hM)
    have hm_pts : ∀ y ∈ s, y ∈ (st m).pts := fun y hy ↦
      (hst_mono (le_max_right _ m2)).2.2.1 (hm2 y hy)
    have hex_q : ∃ q ∈ E0 D (Ds n) pMinus k, sOf D q = s := hsL0
    let q := hex_q.choose
    have hqE0 : q ∈ E0 D (Ds n) pMinus k := hex_q.choose_spec.1
    have hqs : sOf D q = s := hex_q.choose_spec.2
    have hpmq : ∀ M ∈ pMinus.val, ∀ K ∈ q.val, ltS M K := hqE0.2.choose
    let r : (DJPoset D) := chainUnion pMinus q hpmq
    have hrDn : r ∈ Ds n := hqE0.2.choose_spec
    have hrRU : r ∈ RU := by
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rw [hst_succ m]; dsimp only [gameStep]
      have hDmem : Ds n ∈ Ds m :: seen m := by
        rcases eq_or_lt_of_le hm_n with hEq | hlt
        · rw [hEq]; exact List.mem_cons_self ..
        · exact List.mem_cons_of_mem _ (hseen_mem m n hlt)
      refine Or.inr (mem_iUnion₂.2 ⟨Ds n, hDmem, mem_iUnion₂.2 ⟨pMinus, hm_B,
        mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨s, hm_pts, ?_⟩⟩⟩⟩)
      change r ∈ if h : ∃ q ∈ E0 D (Ds n) pMinus k, sOf D q = s then
        {chainUnion pMinus h.choose h.choose_spec.1.2.choose} else ∅
      simp only [hex_q, ↓reduceDIte]
      rfl
    have hq_lt_N : ∀ M ∈ q.val, ltS M N := fun M hMq ↦ by
      have hMr : M ∈ r.val := by
        change M ∈ pMinus.val ∪ q.val; exact Finset.mem_union_right _ hMq
      obtain ⟨m', hm'⟩ := mem_iUnion.1 hrRU
      exact (hltN_iff M).2 (mem_iUnion.2 ⟨m', (st m').R_in_B r hm' M hMr⟩)
    exact ⟨q, hqE0, hqs, hpmq, hrDn, hRU_eq ▸ hrRU, hq_lt_N⟩

/-- Dow–Juhász Lemma 3.1 (pruning argument): given a master model `N` containing `p ∈ D_set` and
satisfying the tree-capture and witness properties for `(D_set, Rplay)`, there exists
`r ∈ D_set ∩ Rplay` compatible with `p`. -/
private lemma exists_compatible_in_master (D : DJData X Y) (D_set Rplay : Set (DJPoset D))
    (N : (SModel D))
    (hTree : ∀ (pMinus : (DJPoset D)) k, (∀ M ∈ pMinus.val, ltS M N) →
      T0 D D_set pMinus k ∈ N.val.trees)
    (hWit : ∀ (pMinus : (DJPoset D)) k (s : List Y),
      (∀ M ∈ pMinus.val, ltS M N) → (∀ y ∈ s, y ∈ N.val.pts) → s ∈ L0 D D_set pMinus k →
      ∃ q ∈ E0 D D_set pMinus k, sOf D q = s ∧
        ∃ h : ∀ M ∈ pMinus.val, ∀ K ∈ q.val, ltS M K,
          chainUnion pMinus q h ∈ D_set ∧ chainUnion pMinus q h ∈ Rplay ∧
          ∀ M ∈ q.val, ltS M N)
    {p : (DJPoset D)} (hpD : p ∈ D_set) (hNp : N ∈ p.val) :
    ∃ r ∈ D_set ∩ Rplay, Compatible p r := by
  classical
  let pMinusFin : Finset (SModel D) := p.val.filter fun M ↦ ltS M N
  let pPlusFin : Finset (SModel D) := p.val.filter fun M ↦ M = N ∨ ltS N M
  let pMinus : (DJPoset D) := ⟨pMinusFin, fun a ha b hb hab ↦
    p.property a (Finset.mem_filter.1 ha).1 b (Finset.mem_filter.1 hb).1 hab⟩
  let pPlus : (DJPoset D) := ⟨pPlusFin, fun a ha b hb hab ↦
    p.property a (Finset.mem_filter.1 ha).1 b (Finset.mem_filter.1 hb).1 hab⟩
  have hpMinus_lt_N : ∀ M ∈ pMinus.val, ltS M N := fun M hM ↦ (Finset.mem_filter.1 hM).2
  have hpMinus_lt_pPlus : ∀ M ∈ pMinus.val, ∀ K ∈ pPlus.val, ltS M K := by
    intro M hM K hK
    rcases (Finset.mem_filter.1 hK).2 with rfl | hNK
    · exact hpMinus_lt_N M hM
    · exact ltS_trans (hpMinus_lt_N M hM) hNK
  have hp_eq_union : chainUnion pMinus pPlus hpMinus_lt_pPlus = p := by
    apply Subtype.ext; ext M
    simp only [chainUnion, Finset.mem_union, pMinus, pPlus, pMinusFin, pPlusFin, Finset.mem_filter]
    constructor
    · rintro (⟨hM, _⟩ | ⟨hM, _⟩) <;> exact hM
    · intro hM
      by_cases hMN : M = N
      · exact Or.inr ⟨hM, Or.inl hMN⟩
      · rcases p.property M hM N hNp hMN with h | h
        · exact Or.inl ⟨hM, h⟩
        · exact Or.inr ⟨hM, Or.inr h⟩
  have hN_in_pPlus : N ∈ pPlus.val := Finset.mem_filter.2 ⟨hNp, Or.inl rfl⟩
  have hpPlus_pos : 0 < pPlus.val.card := Finset.card_pos.2 ⟨N, hN_in_pPlus⟩
  let k : ℕ := pPlus.val.card - 1
  have hk_card : pPlus.val.card = k + 1 := (Nat.sub_add_cancel hpPlus_pos).symm
  have hpPlus_E0 : pPlus ∈ E0 D D_set pMinus k :=
    ⟨hk_card, hpMinus_lt_pPlus, hp_eq_union.symm ▸ hpD⟩
  let T_init : Set (List Y) := T0 D D_set pMinus k
  have hT_init_mem : T_init ∈ N.val.trees := hTree pMinus k hpMinus_lt_N
  let Lplus := toSortedList pPlus
  obtain ⟨hLlen, hLmem, hLpw⟩ := toSortedList_spec pPlus
  have hLlen_k : Lplus.length = k + 1 := hLlen.trans hk_card
  let sp : List Y := sOf D pPlus
  have hsp_len : sp.length = k + 1 := by simp [sp, sOf, Lplus, hLlen_k]
  have hsp_T0 : sp ∈ T_init := ⟨sp, ⟨pPlus, hpPlus_E0, rfl⟩, List.prefix_refl sp⟩
  have hL_ge_N : ∀ (j : ℕ) (hj : j < Lplus.length), Lplus[j] = N ∨ ltS N Lplus[j] := fun j hj ↦
    (Finset.mem_filter.1 ((hLmem _).1 (List.getElem_mem hj))).2
  have hpref_closed : ∀ j, ∀ {u v : List Y}, v ∈ pruneTop D.𝒜 T_init k j → u <+: v →
      u ∈ pruneTop D.𝒜 T_init k j := by
    intro j
    induction j with
    | zero => intro u v ⟨s, hs, hvs⟩ huv; exact ⟨s, hs, huv.trans hvs⟩
    | succ j ihj =>
      intro u v hv huv
      refine ⟨ihj hv.1 huv, ?_⟩
      obtain ⟨w, hwT, hwlen, hwA, hcomp⟩ := hv.2
      refine ⟨w, hwT, hwlen, hwA, ?_⟩
      rcases hcomp with hwv | hvw
      · have hw_eq : v.take w.length = w := by obtain ⟨t, rfl⟩ := hwv; simp only [List.take_left']
        have hu_eq : v.take u.length = u := by obtain ⟨t, rfl⟩ := huv; simp only [List.take_left']
        by_cases hlen : w.length ≤ u.length
        · left; rw [← hw_eq, ← hu_eq]; exact List.take_prefix_take_left hlen
        · right; rw [← hw_eq, ← hu_eq]; exact List.take_prefix_take_left (Nat.le_of_not_le hlen)
      · exact Or.inr (huv.trans hvw)
  have hsp_prune : ∀ i ≤ k + 1, sp ∈ pruneTop D.𝒜 T_init k i := by
    intro i
    induction i with
    | zero => intro _; exact hsp_T0
    | succ i ih =>
      intro hi
      have hsp_prev : sp ∈ pruneTop D.𝒜 T_init k i := ih (by omega)
      let idx := k - i
      have hidx_lt : idx < Lplus.length := by omega
      let Mj : (SModel D) := Lplus[idx]
      let tp : List Y := sp.take idx
      have htp_pref : tp <+: sp := List.take_prefix idx sp
      have htp_len : tp.length = idx := by simp [tp, hsp_len]; omega
      have htp_cons : tp ++ [yOf D Mj] <+: sp := by
        have htake : sp.take (idx + 1) = tp ++ [sp[idx]'(by omega)] := by
          simp only [List.take_add_one, List.take_append_getElem, tp]
        have hget : sp[idx]'(by omega) = yOf D Mj := by simp only [sOf, List.getElem_map, sp, Mj,
            Lplus]
        rw [← hget, ← htake]
        exact List.take_prefix (idx + 1) sp
      have htp_in : tp ∈ pruneTop D.𝒜 T_init k i := hpref_closed i hsp_prev htp_pref
      have htp_suc : yOf D Mj ∈ suc (pruneTop D.𝒜 T_init k i) tp :=
        hpref_closed i hsp_prev htp_cons
      have hTi_in_Mj : pruneTop D.𝒜 T_init k i ∈ Mj.val.trees := by
        have hTi_N : pruneTop D.𝒜 T_init k i ∈ N.val.trees :=
          SModel.closed_pruneTop N hT_init_mem k i
        rcases hL_ge_N idx hidx_lt with heq | hlt
        · have hMjN : Mj = N := heq; exact hMjN ▸ hTi_N
        · exact (ltS_props hlt).2.2.2.1 hTi_N
      have htp_pts : ∀ y ∈ tp, y ∈ Mj.val.pts := by
        intro y hy
        obtain ⟨r, hr, hry⟩ := List.mem_iff_getElem.1 hy
        have hr_lt : r < idx := by rwa [htp_len] at hr
        have hget_tp : tp[r]'hr = sp[r]'(by omega) := List.getElem_take
        have hget_sp : sp[r]'(by omega) = yOf D (Lplus[r]'(by omega)) := by simp only [sOf,
            List.getElem_map, sp, Lplus]
        have hlt_r : ltS (Lplus[r]'(by omega)) Mj :=
          List.pairwise_iff_getElem.1 hLpw r idx (by omega) hidx_lt hr_lt
        rw [← hry, hget_tp, hget_sp]
        exact (ltS_props hlt_r).2.1
      have hsuc_H : suc (pruneTop D.𝒜 T_init k i) tp ∈ (ℋ D) :=
        SModel.closed_claim Mj hTi_in_Mj htp_pts htp_suc
      exact ⟨hsp_prev, tp, htp_in, htp_len, D.H_has_A _ hsuc_H, Or.inl htp_pref⟩
  let T_final := pruneTop D.𝒜 T_init k (k + 1)
  have hT_final_N : T_final ∈ N.val.trees := SModel.closed_pruneTop N hT_init_mem k (k + 1)
  have hnil_final : ([] : List Y) ∈ T_final :=
    hpref_closed (k + 1) (hsp_prune (k + 1) le_rfl) List.nil_prefix
  have hbuild : ∀ j ≤ k + 1, ∃ s : List Y, s.length = j ∧ s ∈ T_final ∧
      (∀ y ∈ s, y ∈ N.val.pts ∧ D.ι y ∈ W D p N) := by
    intro j
    induction j with
    | zero => intro _; exact ⟨[], rfl, hnil_final, fun _ h ↦ nomatch h⟩
    | succ j ih =>
      intro hj
      obtain ⟨s, hslen, hsT, hsprops⟩ := ih (by omega)
      have hsuc_hatA : ∃ A ∈ D.𝒜, A ⊆ suc T_final s :=
        pruneTop_suc_has_mem (k + 1) le_rfl s hsT (by omega) (by omega)
      obtain ⟨A, hAN, hAsub⟩ :=
        SModel.closed_hatA N hT_final_N (fun y hy ↦ (hsprops y hy).1) hsuc_hatA
      have hyN_cl := D.yOfFams_sample N.fams_sub N.fams_countable hAN
      obtain ⟨_, hwW, y, hyA, rfl⟩ :=
        mem_closure_iff.1 hyN_cl (W D p N) (isOpen_W D p N) (mem_W D p N)
      refine ⟨s ++ [y], by simp [hslen], hAsub hyA.1, fun z hz ↦ ?_⟩
      rcases List.mem_append.1 hz with hzs | hzy
      · exact hsprops z hzs
      · rcases List.mem_singleton.1 hzy with rfl
        exact ⟨SModel.fams_pts N hyA.2, hwW⟩
  obtain ⟨s, hslen, hsT, hsprops⟩ := hbuild (k + 1) le_rfl
  have hs_L0 : s ∈ L0 D D_set pMinus k := by
    obtain ⟨s', hs'L0, hss'⟩ := pruneTop_subset D.𝒜 T_init k (k + 1) hsT
    obtain ⟨q', hq'E0, rfl⟩ := hs'L0
    have hs'_len : (sOf D q').length = k + 1 := by simp [sOf, (toSortedList_spec q').1, hq'E0.1]
    have heq : s = sOf D q' := hss'.eq_of_length (hslen.trans hs'_len.symm)
    exact heq ▸ ⟨q', hq'E0, rfl⟩
  obtain ⟨q, _, hqs, hpmq, hrD, hrR, hq_lt_N⟩ :=
    hWit pMinus k s hpMinus_lt_N (fun y hy ↦ (hsprops y hy).1) hs_L0
  let r : (DJPoset D) := chainUnion pMinus q hpmq
  have hr_lt_pPlus : ∀ M ∈ r.val, ∀ K ∈ pPlus.val, ltS M K := by
    intro M hMr K hKp
    have hMN : ltS M N := by
      change M ∈ pMinus.val ∪ q.val at hMr
      rcases Finset.mem_union.1 hMr with hMpm | hMq
      · exact (Finset.mem_filter.1 hMpm).2
      · exact hq_lt_N M hMq
    rcases (Finset.mem_filter.1 hKp).2 with rfl | hNK
    · exact hMN
    · exact ltS_trans hMN hNK
  let u : (DJPoset D) := chainUnion r pPlus hr_lt_pPlus
  have hru : r ≤ u := by
    refine ⟨Finset.subset_union_left, fun M hMu hMr K hKr hMK _ ↦ ?_⟩
    change M ∈ r.val ∪ pPlus.val at hMu
    rcases Finset.mem_union.1 hMu with hM' | hMp
    · exact (hMr hM').elim
    · exact (ltS_asymm (hr_lt_pPlus K hKr M hMp) hMK).elim
  have hpu : p ≤ u := by
    have hpsub : p.val ⊆ u.val := by
      intro M hMp
      have hMp' : M ∈ pMinus.val ∪ pPlus.val := by
        have hEq := congrArg Subtype.val hp_eq_union
        rw [← hEq] at hMp
        exact hMp
      change M ∈ (pMinus.val ∪ q.val) ∪ pPlus.val
      rcases Finset.mem_union.1 hMp' with hMpm | hMpp
      · exact Finset.mem_union_left _ (Finset.mem_union_left _ hMpm)
      · exact Finset.mem_union_right _ hMpp
    refine ⟨hpsub, fun M hMu hMp K hKp hMK hKmin ↦ ?_⟩
    have hMq : M ∈ q.val := by
      change M ∈ (pMinus.val ∪ q.val) ∪ pPlus.val at hMu
      rcases Finset.mem_union.1 hMu with hMr | hMpp
      · rcases Finset.mem_union.1 hMr with hMpm | hMq
        · exact (hMp (Finset.mem_filter.1 hMpm).1).elim
        · exact hMq
      · exact (hMp (Finset.mem_filter.1 hMpp).1).elim
    have hKN : K = N := by
      by_contra hne
      rcases p.property K hKp N hNp hne with hlt | hlt
      · exact ltS_asymm (hpmq K (Finset.mem_filter.2 ⟨hKp, hlt⟩) M hMq) hMK
      · exact hKmin N hNp (hq_lt_N M hMq) hlt
    subst hKN
    have hyM_s : yOf D M ∈ s := by
      rw [← hqs, sOf]
      exact List.mem_map.2 ⟨M, (toSortedList_spec q).2.1 M |>.2 hMq, rfl⟩
    exact (hsprops (yOf D M) hyM_s).2
  exact ⟨r, ⟨hrD, hrR⟩, ⟨u, hpu, hru⟩⟩

/-- **Properness of Dow–Juhász's forcing poset** (Lemma 3.1 of Dow–Juhász 2022, verified in the
Baumgartner–Shelah properness game `SetTheory.IsProper`). -/
private theorem isProper_DJPoset (D : DJData X Y) : IsProper (DJPoset D) := by
  classical
  intro p₀
  refine ⟨fun L ↦ (runGame D p₀ L).1.R, fun L ↦ (runGame D p₀ L).1.R_cnt, ?_⟩
  intro Ds hDs
  obtain ⟨N, hp₀_ltN, hTree, hWit⟩ := exists_master_model D p₀ Ds
  let q₀ : (DJPoset D) := insertTop p₀ N hp₀_ltN
  refine ⟨q₀, le_insertTop p₀ N hp₀_ltN, fun n p' hq₀p' ↦ ?_⟩
  obtain ⟨p, hpDn, hp'p⟩ := hDs n p'
  have hNq₀ : N ∈ q₀.val := Finset.mem_insert_self N p₀.val
  have hNp : N ∈ p.val := (hq₀p'.1.trans hp'p.1) hNq₀
  obtain ⟨r, hr, hcomp⟩ := exists_compatible_in_master D (Ds n)
    (⋃ k : ℕ, (runGame D p₀ ((List.range (k + 1)).map Ds)).1.R) N
    (hTree n) (hWit n) hpDn hNp
  exact ⟨r, hr, Compatible.of_le_left hp'p hcomp⟩

/-- **The sequence of Dow–Juhász (2022, Theorem 3.1)**: under `SetTheory.PFA`, any `DJData X Y`
produces an `ω₁`-sequence in `Y` such that at every stage there is a point `s` with the earlier
members in the neighbourhood `U s` and the later ones allowed by the large set `away s`. -/
theorem exists_sequence_of_pfa (hPFA : PFA) (D : DJData X Y) :
    ∃ x : OrdinalCombinatorics.OmegaOne → Y, ∀ δ, ∃ s : Y, (∀ η < δ, D.ι (x η) ∈ D.U s) ∧
      ∀ ζ, δ ≤ ζ → x ζ ∈ D.cl (D.away s) ∧ D.ι (x ζ) ∈ closure (D.ι '' D.away s) := by
  classical
  let D_ord (α : Ord1) : Set (DJPoset D) := {p | ∃ M ∈ p.val, α ≤ M.val.ord}
  have hD_cof : ∀ α : Ord1, IsCofinal (D_ord α) := by
    intro α p
    let B₀ : Set (SModel D) := ⋃ M ∈ p.val, {K : (SModel D) | K = M ∨ ltS K M}
    have hB₀_cnt : B₀.Countable :=
      (Finset.countable_toSet p.val).biUnion fun M _ ↦ countable_le_model M
    have hB₀_down : ∀ M ∈ B₀, ∀ K : (SModel D), ltS K M → K ∈ B₀ := by
      intro M hM K hKM
      obtain ⟨M0, hM0, hMM0⟩ := by simpa only [B₀, mem_iUnion] using hM
      refine mem_iUnion₂.2 ⟨M0, hM0, ?_⟩
      rcases hMM0 with rfl | hlt
      · exact Or.inr hKM
      · exact Or.inr (ltS_trans hKM hlt)
    obtain ⟨N, _, _, _, hαN, hltN⟩ :=
      exists_suitable_above D countable_empty countable_empty (empty_subset _)
        countable_empty α hB₀_cnt hB₀_down
    have hpN : ∀ M ∈ p.val, ltS M N := fun M hM ↦
      (hltN M).2 (mem_iUnion₂.2 ⟨M, hM, Or.inl rfl⟩)
    have hNmem : N ∈ (insertTop p N hpN).val := Finset.mem_insert_self N p.val
    exact ⟨insertTop p N hpN, ⟨N, hNmem, hαN.le⟩, le_insertTop p N hpN⟩
  have hfam_card : #(range D_ord) ≤ ℵ₁ :=
    Cardinal.mk_range_le.trans (le_of_eq card_ord1)
  obtain ⟨G, hGfilt, hGmeet⟩ :=
    (pfa_iff_cofinal.1 hPFA) (DJPoset D) (isProper_DJPoset D) (range D_ord)
      (by rintro _ ⟨α, rfl⟩; exact hD_cof α) hfam_card
  let 𝒞 : Set (SModel D) := ⋃ p ∈ G, (p.val : Set (SModel D))
  have h𝒞_lin : ∀ M ∈ 𝒞, ∀ N ∈ 𝒞, M ≠ N → ltS M N ∨ ltS N M := by
    intro M hM N hN hne
    obtain ⟨p, hpG, hMp⟩ := by simpa only [𝒞, mem_iUnion] using hM
    obtain ⟨q, hqG, hNq⟩ := by simpa only [𝒞, mem_iUnion] using hN
    obtain ⟨r, _, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
    exact r.property M (hpr.1 hMp) N (hqr.1 hNq) hne
  have h𝒞_unbounded : ∀ α : Ord1, ∃ M ∈ 𝒞, α ≤ M.val.ord := by
    intro α
    obtain ⟨p, hpG, M, hMp, hαM⟩ := hGmeet (D_ord α) ⟨α, rfl⟩
    exact ⟨M, mem_iUnion₂.2 ⟨p, hpG, hMp⟩, hαM⟩
  have hpick_next : ∀ (α : Ord1) (prev : ∀ β < α, {M : (SModel D) // M ∈ 𝒞}),
      (𝒞 \ range fun β : Iio α ↦ (prev β.val β.property).val).Nonempty := by
    intro α prev
    have hcnt : (range fun β : Iio α ↦ (prev β.val β.property).val.val.ord).Countable :=
      countable_range _
    obtain ⟨b, hb⟩ := exists_bound_of_countable hcnt
    obtain ⟨M, hM𝒞, hbM⟩ := h𝒞_unbounded b
    refine ⟨M, hM𝒞, ?_⟩
    rintro ⟨⟨β, hβ⟩, hEq⟩
    have hlt : M.val.ord < b := hEq ▸ hb ⟨⟨β, hβ⟩, rfl⟩
    exact not_lt_of_ge hbM hlt
  let recF : Ord1 → {M : (SModel D) // M ∈ 𝒞} :=
    wellFounded_lt.fix fun α prev ↦
      let S := 𝒞 \ range fun β : Iio α ↦ (prev β.val β.property).val
      have hne := hpick_next α prev
      let m := (wellFounded_ltS D).min S hne
      ⟨m, ((wellFounded_ltS D).min_mem (s := S) hne).1⟩
  let f (α : Ord1) : (SModel D) := (recF α).val
  have hf_mem (α : Ord1) : f α ∈ 𝒞 := (recF α).property
  have hf_spec (α : Ord1) :
      (∀ β < α, f β ≠ f α) ∧
      (∀ K ∈ 𝒞, (∀ β < α, f β ≠ K) → ¬ltS K (f α)) := by
    let Sα := 𝒞 \ range fun β : Iio α ↦ f β.val
    have hneα : Sα.Nonempty := hpick_next α fun β _ ↦ recF β
    have hfix : recF α =
        ⟨(wellFounded_ltS D).min Sα hneα,
         ((wellFounded_ltS D).min_mem (s := Sα) hneα).1⟩ :=
      wellFounded_lt.fix_eq _ α
    have hval : f α = (wellFounded_ltS D).min Sα hneα := congrArg Subtype.val hfix
    have hmin_mem := (wellFounded_ltS D).min_mem (s := Sα) hneα
    rw [← hval] at hmin_mem
    refine ⟨fun β hβ hEq ↦ hmin_mem.2 ⟨⟨β, hβ⟩, hEq⟩, fun K hK𝒞 hKnew ↦ ?_⟩
    have hKS : K ∈ Sα := ⟨hK𝒞, fun ⟨⟨β, hβ⟩, hEq⟩ ↦ hKnew β hβ hEq⟩
    rw [hval]
    exact (wellFounded_ltS D).not_lt_min (s := Sα) hKS
  have hf_init (α : Ord1) {K : (SModel D)} (hK𝒞 : K ∈ 𝒞) (hKlt : ltS K (f α)) :
      ∃ β < α, f β = K := by
    by_contra hno
    push Not at hno
    exact (hf_spec α).2 K hK𝒞 hno hKlt
  have hf_mono : ∀ {β α : Ord1}, β < α → ltS (f β) (f α) := by
    intro β α hβα
    have hne : f β ≠ f α := (hf_spec α).1 β hβα
    rcases h𝒞_lin (f β) (hf_mem β) (f α) (hf_mem α) hne with h | h
    · exact h
    · obtain ⟨γ, hγβ, hEq⟩ := hf_init β (hf_mem α) h
      exact ((hf_spec α).1 γ (hγβ.trans hβα) hEq).elim
  have hp_ex : ∀ α : Ord1, ∃ p ∈ G, f α ∈ p.val := fun α ↦ by
    obtain ⟨p, hpG, hMp⟩ := mem_iUnion₂.1 (hf_mem α)
    exact ⟨p, hpG, hMp⟩
  choose pOf hpOfG hf_in_pOf using hp_ex
  have hg_ex : ∀ α : Ord1, ⊥ < α →
      ∃ γ < α, ∀ K ∈ (pOf α).val, ltS K (f α) → K = f γ ∨ ltS K (f γ) := by
    intro α hα
    let below := (pOf α).val.filter fun K ↦ ltS K (f α)
    by_cases hne : below.Nonempty
    · have hmax : ∀ (s : Finset (SModel D)), s.Nonempty →
          (∀ a ∈ s, ∀ b ∈ s, a ≠ b → ltS a b ∨ ltS b a) →
          ∃ M ∈ s, ∀ K ∈ s, K = M ∨ ltS K M := by
        intro s
        induction hcard : s.card using Nat.strong_induction_on generalizing s with
        | ind n ih =>
          intro hs hch
          obtain ⟨a, ha⟩ := hs
          by_cases hrest : (s.erase a).Nonempty
          · have hch' : ∀ x ∈ s.erase a, ∀ y ∈ s.erase a, x ≠ y → ltS x y ∨ ltS y x :=
              fun x hx y hy hne ↦
                hch x (Finset.mem_of_mem_erase hx) y (Finset.mem_of_mem_erase hy) hne
            obtain ⟨M, hM, hMmax⟩ := ih (s.erase a).card
              (hcard ▸ Finset.card_erase_lt_of_mem ha) (s.erase a) rfl hrest hch'
            have hMa : M ≠ a := (Finset.mem_erase.1 hM).1
            have hMs : M ∈ s := Finset.mem_of_mem_erase hM
            rcases hch a ha M hMs (Ne.symm hMa) with haM | hMa_lt
            · refine ⟨M, hMs, fun K hK ↦ ?_⟩
              by_cases hKa : K = a
              · exact Or.inr (hKa ▸ haM)
              · exact hMmax K (Finset.mem_erase.2 ⟨hKa, hK⟩)
            · refine ⟨a, ha, fun K hK ↦ ?_⟩
              by_cases hKa : K = a
              · exact Or.inl hKa
              · rcases hMmax K (Finset.mem_erase.2 ⟨hKa, hK⟩) with rfl | hKM
                · exact Or.inr hMa_lt
                · exact Or.inr (ltS_trans hKM hMa_lt)
          · refine ⟨a, ha, fun K hK ↦ ?_⟩
            by_contra hKa
            push Not at hKa
            exact hrest ⟨K, Finset.mem_erase.2 ⟨hKa.1, hK⟩⟩
      obtain ⟨M, hMbel, hMmax⟩ := hmax below hne fun a ha b hb hab ↦
        (pOf α).property a (Finset.mem_filter.1 ha).1 b (Finset.mem_filter.1 hb).1 hab
      have hMp : M ∈ (pOf α).val := (Finset.mem_filter.1 hMbel).1
      have hMlt : ltS M (f α) := (Finset.mem_filter.1 hMbel).2
      have hM𝒞 : M ∈ 𝒞 := mem_iUnion₂.2 ⟨pOf α, hpOfG α, hMp⟩
      obtain ⟨γ, hγα, hEq⟩ := hf_init α hM𝒞 hMlt
      refine ⟨γ, hγα, fun K hKp hKlt ↦ ?_⟩
      exact hEq ▸ hMmax K (Finset.mem_filter.2 ⟨hKp, hKlt⟩)
    · refine ⟨⊥, hα, fun K hKp hKlt ↦ ?_⟩
      exact (hne ⟨K, Finset.mem_filter.2 ⟨hKp, hKlt⟩⟩).elim
  let g : Ord1 → Ord1 := fun α ↦
    if h : ⊥ < α then (hg_ex α h).choose else ⊥
  have hg_lt : ∀ α ∈ Ioi (⊥ : Ord1), g α < α := fun α hα ↦ by
    dsimp only [g]
    simp only [mem_Ioi.1 hα, ↓reduceDIte]
    exact (hg_ex α (mem_Ioi.1 hα)).choose_spec.1
  have hg_bound : ∀ α (hα : ⊥ < α), ∀ K ∈ (pOf α).val, ltS K (f α) →
      K = f (g α) ∨ ltS K (f (g α)) := fun α hα ↦ by
    dsimp only [g]; simp only [hα, ↓reduceDIte]; exact (hg_ex α hα).choose_spec.2
  have hIoi_stat : IsStationary (Ioi (⊥ : Ord1)) := fun C hC ↦
    let ⟨a, haC, _⟩ := (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi ⊥)).isCofinal ⊥
    ⟨a, haC.2, haC.1⟩
  obtain ⟨γ₀, hγ₀_stat⟩ := fodor_omegaOne hIoi_stat hg_lt
  let E : Set Ord1 := {a ∈ Ioi (⊥ : Ord1) | g a = γ₀} ∩ Ioi γ₀
  have hE_stat : IsStationary E := isStationary_inter_club hγ₀_stat (isClub_Ioi γ₀)
  have hE_unc : ¬E.Countable := uncountable_of_isStationary hE_stat
  obtain ⟨e, he_mono, he_mem⟩ := exists_strictMono_of_uncountable_omegaOne hE_unc
  have hleft_U : ∀ {α β : Ord1}, α < β →
      D.ι (yOf D (f (e α))) ∈ D.U (yOf D (f (e β))) := by
    intro α β hαβ
    have hEα := he_mem α
    have hEβ := he_mem β
    have hγ₀_lt_eα : γ₀ < e α := mem_Ioi.1 hEα.2
    have heα_lt_eβ : e α < e β := he_mono hαβ
    have hgβ : g (e β) = γ₀ := hEβ.1.2
    have hfeα_lt_feβ : ltS (f (e α)) (f (e β)) := hf_mono heα_lt_eβ
    have hfγ₀_lt_feα : ltS (f γ₀) (f (e α)) := hf_mono hγ₀_lt_eα
    have hnot_in : f (e α) ∉ (pOf (e β)).val := by
      intro hin
      rcases hg_bound (e β) (mem_Ioi.1 hEβ.1.1) (f (e α)) hin hfeα_lt_feβ with hEq | hlt
      · rw [hgβ] at hEq
        exact ltS_irrefl (f γ₀) (hEq ▸ hfγ₀_lt_feα)
      · rw [hgβ] at hlt
        exact ltS_asymm hfγ₀_lt_feα hlt
    have hmin_feβ : ∀ K ∈ (pOf (e β)).val, ltS (f (e α)) K → ¬ltS K (f (e β)) := by
      intro K hKp hfeαK hKfeβ
      rcases hg_bound (e β) (mem_Ioi.1 hEβ.1.1) K hKp hKfeβ with hEq | hlt
      · rw [hgβ] at hEq
        exact ltS_asymm hfγ₀_lt_feα (hEq ▸ hfeαK)
      · rw [hgβ] at hlt
        exact ltS_asymm (ltS_trans hfγ₀_lt_feα hfeαK) hlt
    obtain ⟨r, _, hαr, hβr⟩ := hGfilt.2.1 (pOf (e α)) (hpOfG (e α)) (pOf (e β)) (hpOfG (e β))
    have hfeα_r : f (e α) ∈ r.val := hαr.1 (hf_in_pOf (e α))
    have hW := hβr.2 (f (e α)) hfeα_r hnot_in (f (e β)) (hf_in_pOf (e β)) hfeα_lt_feβ hmin_feβ
    exact W_subset_U D (hf_in_pOf (e β)) hW
  exact ⟨fun δ ↦ yOf D (f (e (oddO δ))), fun δ ↦ ⟨yOf D (f (e (evenO δ))),
    fun η hη ↦ hleft_U (oddO_lt_evenO hη),
    fun ζ hζ ↦ D.yOf_mem_closure_away (hf_mono (he_mono (evenO_lt_oddO hζ)))⟩⟩

/-- **Dow–Juhász (2022, Theorem 3.1)**: under `SetTheory.PFA`, any `DJData X Y` in which
the closures of `U y` and of the image of `away y` are disjoint produces an `ω₁`-free sequence in
`X` taking values in `range D.ι`. -/
private theorem exists_freeSeq_of_pfa (hPFA : PFA) (D : DJData X Y)
    (hdisj : ∀ y, Disjoint (closure (D.U y)) (closure (D.ι '' D.away y))) :
    ∃ x : Ord1 → X, (∀ α, x α ∈ range D.ι) ∧ IsFreeSeq x := by
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa hPFA
  refine ⟨fun δ ↦ D.ι (x δ), fun δ ↦ ⟨_, rfl⟩, fun δ ↦ ?_⟩
  obtain ⟨s, hl, hr⟩ := hx δ
  refine (hdisj s).mono (closure_mono ?_) (closure_minimal ?_ isClosed_closure)
  · rintro _ ⟨η, hη, rfl⟩
    exact hl η hη
  · rintro _ ⟨ζ, hζ, rfl⟩
    exact (hr ζ hζ).2

end DJData

end DowJuhaszPoset

/-!
## Part 4: Dow–Juhász (2022, Theorem 3.2) and the compact Hausdorff cardinal bound
-/

/-- Countable-closure hull lemma (ZFC): given a topological space `X : Type u` and a basis `B` of
cardinality at most `κ` (with `ℵ₀ ≤ κ`), there is a subset `Y ⊆ X` with `#Y ≤ κ ^ ℵ₀` such that:
1. every nonempty countable intersection of sets in `B` meets `Y`, and
2. for every countable family `𝒜₀` of countable subsets of `Y`, if `⋂ A ∈ 𝒜₀, closure A` is
   nonempty, then it meets `Y`. -/
private theorem exists_omega_closed_hull {X : Type u} [TopologicalSpace X]
    {B : Set (Set X)} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hB : #B ≤ κ) :
    ∃ Y : Set X, #Y ≤ κ ^ (ℵ₀ : Cardinal.{u}) ∧
      (∀ C : ℕ → Set X, (∀ n, C n ∈ B) → (⋂ n, C n).Nonempty → ((⋂ n, C n) ∩ Y).Nonempty) ∧
      (∀ 𝒜₀ : ℕ → Set X, (∀ n, 𝒜₀ n ⊆ Y ∧ (𝒜₀ n).Countable) →
        (⋂ n, closure (𝒜₀ n)).Nonempty → ((⋂ n, closure (𝒜₀ n)) ∩ Y).Nonempty) := by
  classical
  let μ : Cardinal.{u} := κ ^ (ℵ₀ : Cardinal.{u})
  have hμ_inf : (ℵ₀ : Cardinal.{u}) ≤ μ :=
    le_trans hκ (Cardinal.self_le_power _ one_le_aleph0)
  have hμ_pow : μ ^ (ℵ₀ : Cardinal.{u}) = μ := by
    dsimp only [μ]
    rw [← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  have hℵ₁_le_μ : (ℵ₁ : Cardinal.{u}) ≤ μ := by
    have h2 : (2 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) ≤ μ :=
      Cardinal.power_le_power_right (le_trans (by norm_num : (2 : Cardinal.{u}) ≤ ℵ₀) hκ)
    exact (Cardinal.aleph_one_le_continuum).trans h2
  let pickInter (F : ULift.{u} ℕ → Set X) : Set X :=
    if h : (⋂ n : ULift.{u} ℕ, F n).Nonempty then {h.choose} else ∅
  let Y0 : Set X := ⋃ C : ULift.{u} ℕ → B, pickInter (fun n ↦ (C n).val)
  have hY0_card : #Y0 ≤ μ := by
    have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    have hdom : #(ULift.{u} ℕ → B) ≤ μ := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, hnat]
      exact Cardinal.power_le_power_right hB
    calc #Y0
        ≤ #(ULift.{u} ℕ → B) * 1 := by
          refine (Cardinal.mk_iUnion_le_sum_mk).trans ?_
          calc Cardinal.sum (fun C : ULift.{u} ℕ → B ↦ #(pickInter (fun n ↦ (C n).val)))
              ≤ Cardinal.sum (fun _ : ULift.{u} ℕ → B ↦ (1 : Cardinal.{u})) := by
                refine Cardinal.sum_le_sum _ _ fun C ↦ ?_
                dsimp only [pickInter]
                split_ifs <;> simp
            _ = #(ULift.{u} ℕ → B) * 1 := by simp only [sum_const, lift_eq_id, mk_pi, prod_const,
                id_eq, mk_eq_aleph0, mul_one]
      _ = #(ULift.{u} ℕ → B) := mul_one _
      _ ≤ μ := hdom
  let stepS (S : Set X) : Set X :=
    S ∪ ⋃ f : ULift.{u} ℕ → ULift.{u} ℕ → S,
      pickInter (fun n ↦ closure (range fun k : ULift.{u} ℕ ↦ (f n k).val))
  have hstep_card : ∀ {S : Set X}, #S ≤ μ → #(stepS S) ≤ μ := by
    intro S hS
    have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    have hfun : #(ULift.{u} ℕ → S) ≤ μ := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, hnat]
      exact (Cardinal.power_le_power_right hS).trans_eq hμ_pow
    have hdom : #(ULift.{u} ℕ → ULift.{u} ℕ → S) ≤ μ := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, hnat]
      exact (Cardinal.power_le_power_right hfun).trans_eq hμ_pow
    have hU_card : #(⋃ f : ULift.{u} ℕ → ULift.{u} ℕ → S,
        pickInter (fun n ↦ closure (range fun k : ULift.{u} ℕ ↦ (f n k).val))) ≤ μ := by
      refine (Cardinal.mk_iUnion_le_sum_mk).trans ?_
      calc Cardinal.sum (fun f : ULift.{u} ℕ → ULift.{u} ℕ → S ↦
              #(pickInter (fun n ↦ closure (range fun k : ULift.{u} ℕ ↦ (f n k).val))))
          ≤ Cardinal.sum (fun _ : ULift.{u} ℕ → ULift.{u} ℕ → S ↦ (1 : Cardinal.{u})) := by
            refine Cardinal.sum_le_sum _ _ fun _ ↦ ?_
            dsimp only [pickInter]; split_ifs <;> simp
        _ = #(ULift.{u} ℕ → ULift.{u} ℕ → S) := by simp only [sum_const, lift_eq_id, mk_pi,
            prod_const, id_eq, mk_eq_aleph0, mul_one]
        _ ≤ μ := hdom
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add hS hU_card).trans (by rw [Cardinal.add_eq_self hμ_inf]))
  let layer : Ord1 → Set X :=
    wellFounded_lt.fix fun α rec ↦
      Y0 ∪ ⋃ β : Iio α, stepS (rec β.val β.property)
  have hlayer_eq (α : Ord1) : layer α = Y0 ∪ ⋃ β : Iio α, stepS (layer β.val) :=
    wellFounded_lt.fix_eq _ α
  have hlayer_mono : Monotone layer := by
    intro α β hαβ
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact Subset.rfl
    · rw [hlayer_eq β]
      exact subset_union_left.trans (subset_union_of_subset_right
        (subset_iUnion (fun γ : Iio β ↦ stepS (layer γ.val)) ⟨α, hlt⟩) _)
  have hlayer_card : ∀ α : Ord1, #(layer α) ≤ μ := by
    intro α
    refine wellFounded_lt.induction α (C := fun α ↦ #(layer α) ≤ μ) fun α ih ↦ ?_
    rw [hlayer_eq α]
    have hIio_card : #(Iio α) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.le_aleph0_iff_set_countable.2 (to_countable (Iio α))
    have hU_card : #(⋃ β : Iio α, stepS (layer β.val)) ≤ μ := by
      let g : (Σ β : ULift.{u} (Iio α), stepS (layer β.down.val)) →
          ⋃ β : Iio α, stepS (layer β.val) :=
        fun p ↦ ⟨p.2.val, mem_iUnion.2 ⟨p.1.down, p.2.property⟩⟩
      have hsurj : Surjective g := by
        rintro ⟨x, hx⟩
        obtain ⟨β, hβ⟩ := mem_iUnion.1 hx
        exact ⟨⟨ULift.up β, ⟨x, hβ⟩⟩, rfl⟩
      calc #(⋃ β : Iio α, stepS (layer β.val))
          ≤ #(Σ β : ULift.{u} (Iio α), stepS (layer β.down.val)) :=
            Cardinal.mk_le_of_surjective hsurj
        _ = Cardinal.sum (fun β : ULift.{u} (Iio α) ↦ #(stepS (layer β.down.val))) :=
            Cardinal.mk_sigma _
        _ ≤ Cardinal.sum (fun _ : ULift.{u} (Iio α) ↦ μ) :=
            Cardinal.sum_le_sum _ _ fun β ↦ hstep_card (ih β.down.val β.down.property)
        _ = #(ULift.{u} (Iio α)) * μ := by simp only [sum_const, lift_eq_id, mk_uLift, id_eq]
        _ ≤ (ℵ₀ : Cardinal.{u}) * μ := by
            rw [Cardinal.mk_uLift]
            exact mul_le_mul_left
              (by simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{u, 0}.2 hIio_card) μ
        _ = μ := Cardinal.aleph0_mul_eq hμ_inf
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add hY0_card hU_card).trans (by rw [Cardinal.add_eq_self hμ_inf]))
  let Y : Set X := ⋃ α : Ord1, layer α
  have hY_card : #Y ≤ μ := by
    let g : (Σ α : ULift.{u} Ord1, layer α.down) → Y :=
      fun p ↦ ⟨p.2.val, mem_iUnion.2 ⟨p.1.down, p.2.property⟩⟩
    have hsurj : Surjective g := by
      rintro ⟨x, hx⟩
      obtain ⟨α, hα⟩ := mem_iUnion.1 hx
      exact ⟨⟨ULift.up α, ⟨x, hα⟩⟩, rfl⟩
    calc #Y
        ≤ #(Σ α : ULift.{u} Ord1, layer α.down) := Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.sum (fun α : ULift.{u} Ord1 ↦ #(layer α.down)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ULift.{u} Ord1 ↦ μ) :=
          Cardinal.sum_le_sum _ _ fun α ↦ hlayer_card α.down
      _ = #(ULift.{u} Ord1) * μ := by simp only [sum_const, lift_eq_id, mk_uLift, mk_toType,
          CharP.cast_eq_zero, zero_add, card_omega, lift_aleph, Ordinal.lift_one, id_eq]
      _ = (ℵ₁ : Cardinal.{u}) * μ := by
          rw [Cardinal.mk_uLift, card_ord1, Cardinal.lift_aleph, Ordinal.lift_one]
      _ = μ := Cardinal.mul_eq_right hμ_inf hℵ₁_le_μ
          (ne_of_gt (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one))
  refine ⟨Y, hY_card, ?_, ?_⟩
  · intro C hCB hne
    let C' : ULift.{u} ℕ → B := fun n ↦ ⟨C n.down, hCB n.down⟩
    have hne' : (⋂ n : ULift.{u} ℕ, (C' n).val).Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, mem_iInter.2 fun n ↦ mem_iInter.1 hx n.down⟩
    refine ⟨hne'.choose, mem_iInter.2 fun n ↦ mem_iInter.1 hne'.choose_spec (ULift.up n), ?_⟩
    have hmem0 : hne'.choose ∈ Y0 := by
      refine mem_iUnion.2 ⟨C', ?_⟩
      dsimp only [pickInter]
      simp only [hne', ↓reduceDIte]
      rfl
    exact mem_iUnion.2 ⟨⊥, hlayer_eq ⊥ ▸ Or.inl hmem0⟩
  · intro 𝒜₀ h𝒜₀ hne
    have hA_ne : ∀ n, (𝒜₀ n).Nonempty := fun n ↦ by
      obtain ⟨x, hx⟩ := hne
      have hcl : (closure (𝒜₀ n)).Nonempty := ⟨x, mem_iInter.1 hx n⟩
      exact closure_nonempty_iff.1 hcl
    choose e he using fun n ↦ (h𝒜₀ n).2.exists_eq_range (hA_ne n)
    have hstage_ex : ∀ p : ℕ × ℕ, ∃ α : Ord1, e p.1 p.2 ∈ layer α := fun p ↦ by
      have : e p.1 p.2 ∈ Y := (h𝒜₀ p.1).1 (he p.1 ▸ mem_range_self p.2)
      exact mem_iUnion.1 this
    choose stg hstg using hstage_ex
    obtain ⟨α, hα⟩ := exists_bound_of_countable (countable_range stg)
    have hsub_layer : ∀ n k, e n k ∈ layer α := fun n k ↦
      hlayer_mono (hα ⟨(n, k), rfl⟩).le (hstg (n, k))
    let f : ULift.{u} ℕ → ULift.{u} ℕ → layer α :=
      fun n k ↦ ⟨e n.down k.down, hsub_layer n.down k.down⟩
    have hrange_eq : ∀ n : ULift.{u} ℕ,
        (range fun k : ULift.{u} ℕ ↦ (f n k).val) = 𝒜₀ n.down := by
      intro n
      rw [he n.down]
      ext x
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨k.down, hk⟩, fun ⟨k, hk⟩ ↦ ⟨ULift.up k, hk⟩⟩
    have hne' :
        (⋂ n : ULift.{u} ℕ, closure (range fun k : ULift.{u} ℕ ↦ (f n k).val)).Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, mem_iInter.2 fun n ↦ by rw [hrange_eq n]; exact mem_iInter.1 hx n.down⟩
    refine ⟨hne'.choose, mem_iInter.2 fun n ↦ ?_, ?_⟩
    · have := mem_iInter.1 hne'.choose_spec (ULift.up n)
      rwa [hrange_eq (ULift.up n)] at this
    · refine mem_iUnion.2 ⟨Order.succ α, ?_⟩
      rw [hlayer_eq (Order.succ α)]
      refine Or.inr (mem_iUnion.2 ⟨⟨α, Order.lt_succ α⟩, Or.inr (mem_iUnion.2 ⟨f, ?_⟩)⟩)
      dsimp only [pickInter]
      simp only [hne', ↓reduceDIte]
      rfl

/-- Core Dow–Juhász (2022, Theorem 3.2) engine: given a `Small.{0}` `ω`-closed hull `Y ⊊ X` of a
regular Hausdorff space `X`, `PFA` produces an `ω₁`-free sequence in `X`. -/
private theorem exists_freeSeq_of_hull_pfa (hPFA : PFA) {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [T2Space X] {B : Set (Set X)} (hB : IsTopologicalBasis B)
    {Y : Set X} [Small.{0} Y] {z : X} (hzY : z ∉ Y)
    (hB_inter : ∀ C : ℕ → Set X, (∀ n, C n ∈ B) → (⋂ n, C n).Nonempty →
      ((⋂ n, C n) ∩ Y).Nonempty)
    (hA_inter : ∀ 𝒜₀ : ℕ → Set X, (∀ n, 𝒜₀ n ⊆ Y ∧ (𝒜₀ n).Countable) →
      (⋂ n, closure (𝒜₀ n)).Nonempty → ((⋂ n, closure (𝒜₀ n)) ∩ Y).Nonempty) :
    ∃ x : Ord1 → X, IsFreeSeq x := by
  classical
  have hzGδ_Y : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ z ∈ U n) → ((⋂ n, U n) ∩ Y).Nonempty := by
    intro U hU
    choose b hbB hzb hbU using fun n ↦ hB.isOpen_iff.1 (hU n).1 z (hU n).2
    obtain ⟨y, hyb, hyY⟩ := hB_inter b hbB ⟨z, mem_iInter.2 hzb⟩
    exact ⟨y, mem_iInter.2 fun n ↦ hbU n (mem_iInter.1 hyb n), hyY⟩
  by_cases hcase1 : ∃ H ⊆ Y,
      (∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ z ∈ U n) → ((⋂ n, U n) ∩ H).Nonempty) ∧
      (∀ S ⊆ H, S.Countable → z ∉ closure S)
  · obtain ⟨H, _, hH_Gδ, hH_cnt⟩ := hcase1
    obtain ⟨x, _, hx⟩ := exists_freeSeq_of_gDelta hH_Gδ hH_cnt
    exact ⟨x, hx⟩
  push Not at hcase1
  let e : Y ≃ Shrink.{0} Y := equivShrink Y
  let Y₀ : Type := Shrink.{0} Y
  let ι : Y₀ → X := fun y ↦ (e.symm y).val
  have hι_inj : Injective ι := Subtype.val_injective.comp e.symm.injective
  have hι_range : range ι = Y := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩; exact (e.symm y).property
    · intro hx; exact ⟨e ⟨x, hx⟩, by simp only [Equiv.symm_apply_apply, ι]⟩
  let 𝒜 : Set (Set Y₀) := {A | A.Countable ∧ z ∈ closure (ι '' A)}
  have h𝒜_ne : 𝒜.Nonempty := by
    obtain ⟨S, hSY, hScnt, hzS⟩ := hcase1 Y Subset.rfl hzGδ_Y
    refine ⟨ι ⁻¹' S, hScnt.preimage hι_inj, ?_⟩
    have himg : ι '' (ι ⁻¹' S) = S := by
      rw [image_preimage_eq_iff, hι_range]; exact hSY
    rwa [himg]
  have hZ_ne : ∀ 𝒜₀ ⊆ 𝒜, 𝒜₀.Countable → (⋂ A ∈ 𝒜₀, ι ⁻¹' closure (ι '' A)).Nonempty := by
    intro 𝒜₀ h𝒜₀sub h𝒜₀cnt
    by_cases hne : 𝒜₀.Nonempty
    · obtain ⟨f, hf⟩ := h𝒜₀cnt.exists_eq_range hne
      have hmem : ∀ n, (ι '' f n) ⊆ Y ∧ (ι '' f n).Countable := fun n ↦ by
        have hfn : f n ∈ 𝒜 := h𝒜₀sub (hf ▸ mem_range_self n)
        exact ⟨by rintro _ ⟨y, _, rfl⟩; exact (e.symm y).property, hfn.1.image ι⟩
      have hne_cl : (⋂ n, closure (ι '' f n)).Nonempty :=
        ⟨z, mem_iInter.2 fun n ↦ (h𝒜₀sub (hf ▸ mem_range_self n)).2⟩
      obtain ⟨y, hycl, hyY⟩ := hA_inter (fun n ↦ ι '' f n) hmem hne_cl
      refine ⟨e ⟨y, hyY⟩, mem_iInter₂.2 fun A hA ↦ ?_⟩
      obtain ⟨n, rfl⟩ := hf ▸ hA
      simpa [ι] using mem_iInter.1 hycl n
    · obtain ⟨A₀, hA₀⟩ := h𝒜_ne
      have hA₀_ne : A₀.Nonempty := by
        by_contra hemp
        have hA₀_emp : A₀ = ∅ := not_nonempty_iff_eq_empty.1 hemp
        have hz_cl : z ∈ closure (ι '' A₀) := hA₀.2
        rw [hA₀_emp, image_empty, closure_empty] at hz_cl
        exact hz_cl
      obtain ⟨y₀, _⟩ := hA₀_ne
      exact ⟨y₀, by simp [not_nonempty_iff_eq_empty.1 hne]⟩
  obtain ⟨A_base, hA_base⟩ := h𝒜_ne
  have hsep : ∀ y : Y₀, ∃ (U : Set X) (A : Set Y₀),
      IsOpen U ∧ ι y ∈ U ∧ A ∈ 𝒜 ∧ Disjoint (closure U) (closure (ι '' A)) := by
    intro y
    have hne : ι y ≠ z := fun hEq ↦ hzY (hEq ▸ (e.symm y).property)
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hyU₀, hzV₀, hdisj₀⟩ := t2_separation hne
    obtain ⟨U, hUo, hyU, hUcl⟩ := exists_open_nhds_closure_subset (hU₀o.mem_nhds hyU₀)
    obtain ⟨V, hVo, hzV, hVcl⟩ := exists_open_nhds_closure_subset (hV₀o.mem_nhds hzV₀)
    have hdisjUV : Disjoint (closure U) (closure V) := hdisj₀.mono hUcl hVcl
    let Ay : Set Y₀ := A_base ∩ ι ⁻¹' V
    have hAy_mem : Ay ∈ 𝒜 := by
      refine ⟨hA_base.1.mono inter_subset_left, ?_⟩
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨_, ⟨hwW, hwV⟩, a, haA, rfl⟩ :=
        mem_closure_iff.1 hA_base.2 (W ∩ V) (hWo.inter hVo) ⟨hzW, hzV⟩
      exact ⟨ι a, hwW, a, ⟨haA, hwV⟩, rfl⟩
    have hAy_sub : ι '' Ay ⊆ V := by rintro _ ⟨a, ⟨_, haV⟩, rfl⟩; exact haV
    exact ⟨U, Ay, hUo, hyU, hAy_mem, hdisjUV.mono_right (closure_mono hAy_sub)⟩
  choose U away hUo hyU hawayMem hdisj_UA using hsep
  have hH_has_A : ∀ H : Set Y₀,
      (∀ 𝒜₀ ⊆ 𝒜, 𝒜₀.Countable → (H ∩ ⋂ A ∈ 𝒜₀, ι ⁻¹' closure (ι '' A)).Nonempty) →
      ∃ A ∈ 𝒜, A ⊆ H := by
    intro H hH
    have hGδ_H : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ z ∈ U n) →
        ((⋂ n, U n) ∩ (ι '' H)).Nonempty := by
      intro U hU
      have hrefine : ∀ W : Set X, IsOpen W → z ∈ W →
          ∃ V : Set X, IsOpen V ∧ z ∈ V ∧ closure V ⊆ W := fun W hWo hzW ↦
        exists_open_nhds_closure_subset (hWo.mem_nhds hzW)
      let V : ℕ → Set X := fun n ↦ (hrefine (U n) (hU n).1 (hU n).2).choose
      have hVo : ∀ n, IsOpen (V n) := fun n ↦ (hrefine (U n) (hU n).1 (hU n).2).choose_spec.1
      have hzV : ∀ n, z ∈ V n := fun n ↦ (hrefine (U n) (hU n).1 (hU n).2).choose_spec.2.1
      have hVcl : ∀ n, closure (V n) ⊆ U n := fun n ↦
        (hrefine (U n) (hU n).1 (hU n).2).choose_spec.2.2
      let An (n : ℕ) : Set Y₀ := A_base ∩ ι ⁻¹' V n
      have hAn_mem : ∀ n, An n ∈ 𝒜 := fun n ↦ by
        refine ⟨hA_base.1.mono inter_subset_left, ?_⟩
        rw [mem_closure_iff]
        intro W hWo hzW
        obtain ⟨_, ⟨hwW, hwV⟩, a, haA, rfl⟩ :=
          mem_closure_iff.1 hA_base.2 (W ∩ V n) (hWo.inter (hVo n)) ⟨hzW, hzV n⟩
        exact ⟨ι a, hwW, a, ⟨haA, hwV⟩, rfl⟩
      have h𝒜₀sub : range An ⊆ 𝒜 := by rintro _ ⟨n, rfl⟩; exact hAn_mem n
      obtain ⟨y, hyH, hyZ⟩ := hH (range An) h𝒜₀sub (countable_range An)
      refine ⟨ι y, mem_iInter.2 fun n ↦ ?_, y, hyH, rfl⟩
      have hycl : ι y ∈ closure (ι '' An n) := mem_iInter₂.1 hyZ (An n) ⟨n, rfl⟩
      have hsub : ι '' An n ⊆ V n := by rintro _ ⟨a, ⟨_, ha⟩, rfl⟩; exact ha
      exact hVcl n (closure_mono hsub hycl)
    have hιH_sub : ι '' H ⊆ Y := by rintro _ ⟨y, _, rfl⟩; exact (e.symm y).property
    obtain ⟨S, hSH, hScnt, hzS⟩ := hcase1 (ι '' H) hιH_sub hGδ_H
    refine ⟨ι ⁻¹' S, ⟨hScnt.preimage hι_inj, ?_⟩, ?_⟩
    · have himg : ι '' (ι ⁻¹' S) = S := by
        rw [image_preimage_eq_iff, hι_range]; exact hSH.trans hιH_sub
      rwa [himg]
    · intro y hy
      obtain ⟨y', hy'H, hy'eq⟩ := hSH hy
      exact hι_inj hy'eq ▸ hy'H
  let data : DJData X Y₀ :=
    { ι := ι
      𝒜 := 𝒜
      cl := fun A ↦ ι ⁻¹' closure (ι '' A)
      pick := fun C ↦ ⋃₀ C
      pick_countable := fun _ hf hs ↦ hf.countable.sUnion fun _ ha ↦ (hs ha).1
      Z_nonempty := by
        intro B hb hc
        obtain ⟨y, hy⟩ := hZ_ne B hb hc
        refine ⟨y, mem_iInter₂.mpr fun A ha ↦ ?_⟩
        have hsub : A ⊆ samples (fun C ↦ ⋃₀ C) B := fun x hx ↦
          mem_iUnion₂.mpr ⟨{A}, ⟨finite_singleton _, singleton_subset_iff.mpr ha⟩,
            mem_sUnion.mpr ⟨A, mem_singleton _, hx⟩⟩
        rw [inter_eq_left.mpr hsub]
        exact ⟨mem_iInter₂.mp hy A ha, mem_iInter₂.mp hy A ha⟩
      U := U
      away := away
      U_open := hUo
      mem_U := hyU
      away_mem := hawayMem
      H_has_A := hH_has_A }
  obtain ⟨x, _, hx⟩ := DJData.exists_freeSeq_of_pfa hPFA data hdisj_UA
  exact ⟨x, hx⟩

/-- **Dow–Juhász (2022, Theorem 3.2)**: under `SetTheory.PFA`, every regular Hausdorff space
`X : Type` with no `ω₁`-free sequence and topological basis `B` satisfies
`#X ≤ (max #B ℵ₀) ^ ℵ₀`. -/
theorem pfa_regular_card_le_weight_pow_omega (hPFA : PFA) {X : Type} [TopologicalSpace X]
    [RegularSpace X] [T2Space X] (hnoFree : ∀ x : OrdinalCombinatorics.OmegaOne → X, ¬IsFreeSeq x)
    {B : Set (Set X)} (hB : IsTopologicalBasis B) :
    #X ≤ (max #B ℵ₀) ^ (ℵ₀ : Cardinal.{0}) := by
  by_contra hlt
  push Not at hlt
  obtain ⟨Y, hYcard, hB_inter, hA_inter⟩ :=
    exists_omega_closed_hull (le_max_right #B ℵ₀) (le_max_left #B ℵ₀)
  have hYne : Y ≠ Set.univ := by
    intro heq
    have : #X ≤ (max #B ℵ₀) ^ (ℵ₀ : Cardinal.{0}) := by
      simpa only [heq, mk_univ] using hYcard
    exact not_lt_of_ge this hlt
  obtain ⟨z, hzY⟩ : ∃ z : X, z ∉ Y := by
    by_contra hall; push Not at hall
    exact hYne (eq_univ_iff_forall.2 hall)
  obtain ⟨x, hx⟩ := exists_freeSeq_of_hull_pfa hPFA hB hzY hB_inter hA_inter
  exact hnoFree x hx

/-- **Dow–Juhász (2022, Theorem 3.2), compact Hausdorff corollary** (universe-polymorphic):
under `SetTheory.PFA`, every compact Hausdorff countably tight space of weight at most `𝔠` has
cardinality at most `𝔠`. -/
theorem pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum
    (hPFA : PFA) {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] [hw : WeightAtMostContinuum X] :
    CardinalityAtMostContinuum X := by
  unfold CardinalityAtMostContinuum
  by_contra hlt
  push Not at hlt
  obtain ⟨B, hB, hBcard⟩ := hw.out
  obtain ⟨Y, hYcard, hB_inter, hA_inter⟩ :=
    exists_omega_closed_hull (Cardinal.aleph0_le_continuum) hBcard
  have hc_pow : (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) = 𝔠 := by
    rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  rw [hc_pow] at hYcard
  have hYne : Y ≠ Set.univ := by
    intro heq
    have : #X ≤ (𝔠 : Cardinal.{u}) := by simpa only [heq, mk_univ] using hYcard
    exact not_lt_of_ge this hlt
  obtain ⟨z, hzY⟩ : ∃ z : X, z ∉ Y := by
    by_contra hall; push Not at hall
    exact hYne (eq_univ_iff_forall.2 hall)
  have : Small.{0} Y := by
    have hle : #Y ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa only [lift_eq_id, id_eq, lift_power, Cardinal.lift_ofNat, lift_aleph0,
          ← two_power_aleph0] using hYcard
    obtain ⟨f, hf⟩ := (Cardinal.le_def Y (ULift.{u, 0} (ℕ → Bool))).1 hle
    exact small_of_injective hf
  obtain ⟨x, hx⟩ := exists_freeSeq_of_hull_pfa hPFA hB hzY hB_inter hA_inter
  exact not_countablyTightSpace_of_isFreeSeq hx inferInstance

end TopologyByExample.CompactHausdorff
