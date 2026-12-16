/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional

/-!
# Batch 7 Parcel B: Arhangel'skiĭ free sequences, `TodorcevicStrongS × (ω + 1)`, and Nyikos–Bella

This file establishes three results for scattered, radial, and countably tight compacta:

1. **Arhangel'skiĭ's free-sequence theorem (1971) and the `CH` tightness exclusion**
   (`TopologyByExample.CompactHausdorff`):
   * `compact_t2_not_countablyTight_exists_free_sequence` (ZFC): every compact Hausdorff space
     that is not countably tight contains a free sequence of length `ω₁`, and in particular a
     discrete subspace of cardinality `ℵ₁`.
   * `compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum`
     (ZFC): combining Arhangel'skiĭ's free sequence with Jones's lemma yields `2 ^ ℵ₁ ≤ 𝔠`.
   * `ch_compact_t2_separable_completelyNormal_countablyTight` (`CH`): under `CH`, every
     separable completely normal compact Hausdorff space has countable tightness.
2. **Product of `OnePointTodorcevicStrongS` with `OnePoint ℕ` under `𝔟 = ℵ₁`**
   (`TopologyByExample.TodorcevicStrongSProdSeq`):
   * `CompactHausdorff.hereditarilySeparable_prod_countable` (ZFC): product of a hereditarily
     separable space with a countable space is hereditarily separable.
   * `TodorcevicStrongSProdSeq.Space`: `OnePointTodorcevicStrongS × OnePoint ℕ`, which under
     `𝔟 = ℵ₁` is compact Hausdorff, zero-dimensional, scattered, separable, hereditarily
     separable, Fréchet–Urysohn, and not completely normal (by Katětov's theorem).
3. **Nyikos–Bella `CH` modified Franklin–Rajagopalan compactification**
   (`TopologyByExample.NyikosBellaChRadial`):
   * Under `CH`, transfinite recursion builds an `ω₁`-cotower `(C_α)` on `ℕ` together with
     almost-disjoint witnesses `(R_α)` such that the one-point compactification
     `OnePoint (ℕ ⊕ OmegaOne)` is compact Hausdorff, zero-dimensional, scattered, separable,
     radial, not countably tight, not hereditarily separable, and not completely normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

namespace TopologyByExample

universe u v

/-! ## Part 1: Arhangel'skiĭ's free-sequence theorem (ZFC) and `CH ⊢ Sep ∧ T₅* ⇒ t ≤ ω` -/

namespace CompactHausdorff

/-- If `B` is countably closed in a compact Hausdorff space `X` and `p ∈ closure B`, then every
countable intersection of open neighbourhoods of `p` meets `B`. -/
private theorem exists_mem_inter_sInter_of_countablyClosed {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {B : Set X} {p : X}
    (hB_closed : ∀ D ⊆ B, D.Countable → closure D ⊆ B) (hp : p ∈ closure B)
    {𝒰 : Set (Set X)} (h𝒰cnt : 𝒰.Countable) (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) (h𝒰p : ∀ U ∈ 𝒰, p ∈ U) :
    (B ∩ ⋂₀ 𝒰).Nonempty := by
  classical
  by_cases h𝒰e : 𝒰 = ∅
  · subst h𝒰e
    obtain ⟨b, hb⟩ := (closure_nonempty_iff.1 ⟨p, hp⟩)
    exact ⟨b, hb, by simp⟩
  have h𝒰ne : 𝒰.Nonempty := Set.ne_empty_iff_nonempty.1 h𝒰e
  have : Countable 𝒰 := h𝒰cnt.to_subtype
  have : Nonempty 𝒰 := h𝒰ne.to_subtype
  obtain ⟨U, hUsurj⟩ := exists_surjective_nat 𝒰
  -- Recursively shrink open neighbourhoods `V n` of `p` with `closure (V n) ⊆ (U n).val` and
  -- `closure (V (n+1)) ⊆ V n`.
  have hshrink : ∀ W : Set X, IsOpen W → p ∈ W →
      ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ W := fun W hWo hpW ↦ by
    obtain ⟨K, hKnhd, hKc, hKW⟩ := exists_mem_nhds_isClosed_subset (hWo.mem_nhds hpW)
    obtain ⟨V, hVK, hVo, hpV⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨V, hVo, hpV, (closure_minimal hVK hKc).trans hKW⟩
  let Vrec : ℕ → {V : Set X // IsOpen V ∧ p ∈ V} :=
    Nat.rec
      (let h := hshrink (U 0).val (h𝒰o _ (U 0).property) (h𝒰p _ (U 0).property)
       ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
      (fun n prev ↦
        let W := prev.val ∩ (U (n + 1)).val
        have hWo : IsOpen W := prev.property.1.inter (h𝒰o _ (U (n + 1)).property)
        have hpW : p ∈ W := ⟨prev.property.2, h𝒰p _ (U (n + 1)).property⟩
        let h := hshrink W hWo hpW
        ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
  have hVcl_U : ∀ n : ℕ, closure (Vrec n).val ⊆ (U n).val := by
    intro n
    cases n with
    | zero =>
      exact (Classical.choose_spec (hshrink (U 0).val (h𝒰o _ (U 0).property)
        (h𝒰p _ (U 0).property))).2.2
    | succ n =>
      exact ((Classical.choose_spec (hshrink ((Vrec n).val ∩ (U (n + 1)).val)
        ((Vrec n).property.1.inter (h𝒰o _ (U (n + 1)).property))
        ⟨(Vrec n).property.2, h𝒰p _ (U (n + 1)).property⟩)).2.2).trans inter_subset_right
  have hV_step : ∀ n : ℕ, (Vrec (n + 1)).val ⊆ (Vrec n).val := fun n ↦
    subset_closure.trans (((Classical.choose_spec (hshrink ((Vrec n).val ∩ (U (n + 1)).val)
      ((Vrec n).property.1.inter (h𝒰o _ (U (n + 1)).property))
      ⟨(Vrec n).property.2, h𝒰p _ (U (n + 1)).property⟩)).2.2).trans inter_subset_left)
  have hV_anti : Antitone (fun n ↦ (Vrec n).val) := antitone_nat_of_succ_le hV_step
  have hpick : ∀ n : ℕ, ∃ b ∈ B, b ∈ (Vrec n).val := fun n ↦ by
    obtain ⟨b, hbV, hbB⟩ :=
      mem_closure_iff.1 hp (Vrec n).val (Vrec n).property.1 (Vrec n).property.2
    exact ⟨b, hbB, hbV⟩
  choose b hbB hbV using hpick
  obtain ⟨y, _, hycl⟩ := isCompact_univ.exists_clusterPt (f := map b atTop)
    (le_principal_iff.2 (Filter.mem_map.2 (Filter.Eventually.of_forall fun _ ↦ mem_univ _)))
  have hyB : y ∈ B := hB_closed (range b) (range_subset_iff.2 hbB) (countable_range b)
    (mem_closure_iff_clusterPt.2 (hycl.mono (le_principal_iff.2
      (Filter.mem_map.2 (Filter.Eventually.of_forall fun n ↦ ⟨n, rfl⟩)))))
  have hyU : y ∈ ⋂₀ 𝒰 := by
    intro W hW
    obtain ⟨n, hn⟩ := hUsurj ⟨W, hW⟩
    have hEq : (U n).val = W := congrArg Subtype.val hn
    rw [← hEq]
    apply hVcl_U n
    have hev : ∀ᶠ m in atTop, b m ∈ (Vrec n).val :=
      eventually_ge_atTop n |>.mono fun m hm ↦ hV_anti hm (hbV m)
    exact mem_closure_iff_clusterPt.2 (hycl.mono (le_principal_iff.2 (Filter.mem_map.2 hev)))
  exact ⟨y, hyB, hyU⟩

/-- **Arhangel'skiĭ's free-sequence theorem (1971)** (ZFC): every compact Hausdorff space that is
not countably tight contains a free sequence `x : OmegaOne → X` of length `ω₁`, meaning
`Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))` for every `α : OmegaOne`. -/
theorem compact_t2_not_countablyTight_exists_free_sequence {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnt : ¬CountablyTightSpace X) :
    ∃ x : OmegaOne → X, ∀ α : OmegaOne,
      Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)) := by
  classical
  have hnt' : ∃ (A : Set X) (p : X), p ∈ closure A ∧ ∀ C ⊆ A, C.Countable → p ∉ closure C := by
    by_contra hall
    push Not at hall
    exact hnt ⟨fun A p hp ↦ hall A p hp⟩
  obtain ⟨A, p, hpA, hnotC⟩ := hnt'
  let B : Set X := {y : X | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hpB_cl : p ∈ closure B :=
    closure_mono (s := A) (t := B)
      (fun a ha ↦ ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a,
        subset_closure (mem_singleton a)⟩) hpA
  have hpnotB : p ∉ B := fun ⟨C, hCA, hCcnt, hpC⟩ ↦ hnotC C hCA hCcnt hpC
  have hB_closed : ∀ D ⊆ B, D.Countable → closure D ⊆ B := by
    intro D hDB hDcnt
    have hpick : ∀ d : D, ∃ C ⊆ A, C.Countable ∧ d.val ∈ closure C := fun d ↦ hDB d.property
    choose C hCA hCcnt hdC using hpick
    let Ctot : Set X := ⋃ d : D, C d
    have : Countable D := hDcnt.to_subtype
    have hCtot_sub : Ctot ⊆ A := iUnion_subset hCA
    have hCtot_cnt : Ctot.Countable := countable_iUnion hCcnt
    have hD_sub : D ⊆ closure Ctot := fun d hd ↦
      closure_mono (subset_iUnion C ⟨d, hd⟩) (hdC ⟨d, hd⟩)
    intro y hy
    exact ⟨Ctot, hCtot_sub, hCtot_cnt, closure_minimal hD_sub isClosed_closure hy⟩
  -- Build `(x α, U α)` by well-founded recursion on `α : OmegaOne`.
  let recStep (α : OmegaOne) (f : ∀ β < α, X × Set X) : X × Set X :=
    let K : Set X := closure (range fun β : Iio α ↦ (f β.val β.property).1)
    let U : Set X :=
      if h : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ Disjoint (closure V) K then
        Classical.choose h
      else Set.univ
    let 𝒰 : Set (Set X) :=
      insert U (range fun β : Iio α ↦ (f β.val β.property).2)
    let x : X :=
      if hx : (B ∩ ⋂₀ 𝒰).Nonempty then Classical.choose hx else p
    (x, U)
  let seq : OmegaOne → X × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) := fun α ↦
    wellFounded_lt.fix_eq recStep α
  let x : OmegaOne → X := fun α ↦ (seq α).1
  let U : OmegaOne → Set X := fun α ↦ (seq α).2
  have hinv : ∀ α : OmegaOne,
      x α ∈ B ∧ IsOpen (U α) ∧ p ∈ U α ∧
      Disjoint (closure (U α)) (closure (x '' Iio α)) ∧
      (∀ β ≤ α, x α ∈ U β) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hK_eq : (range fun β : Iio α ↦ (seq β.val).1) = x '' Iio α := by
        ext z; simp [x]
      have hK_subB : closure (x '' Iio α) ⊆ B := by
        have hsub : x '' Iio α ⊆ B := by
          rintro _ ⟨β, hβα, rfl⟩; exact (ih β (mem_Iio.1 hβα)).1
        exact hB_closed (x '' Iio α) hsub ((OmegaOne.countable_Iio α).image x)
      have hpnotK : p ∉ closure (x '' Iio α) := fun h ↦ hpnotB (hK_subB h)
      have hU_ex : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ Disjoint (closure V) (closure (x '' Iio α)) := by
        have hnhd : (closure (x '' Iio α))ᶜ ∈ 𝓝 p :=
          isClosed_closure.isOpen_compl.mem_nhds hpnotK
        obtain ⟨L, hLnhd, hLc, hLsub⟩ := exists_mem_nhds_isClosed_subset hnhd
        obtain ⟨V, hVL, hVo, hpV⟩ := mem_nhds_iff.1 hLnhd
        exact ⟨V, hVo, hpV, disjoint_compl_left.mono_left ((closure_minimal hVL hLc).trans hLsub)⟩
      have hU_ex' : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧
          Disjoint (closure V) (closure (range fun β : Iio α ↦ (seq β.val).1)) := by
        rwa [hK_eq]
      have hU_def : U α = Classical.choose hU_ex' := by
        change (seq α).2 = _
        rw [hseq_eq α]
        simp only [recStep, hU_ex', ↓reduceDIte]
      have hU_spec := Classical.choose_spec hU_ex'
      have hUo : IsOpen (U α) := hU_def ▸ hU_spec.1
      have hpU : p ∈ U α := hU_def ▸ hU_spec.2.1
      have hUdisj : Disjoint (closure (U α)) (closure (x '' Iio α)) := by
        rw [hU_def, ← hK_eq]; exact hU_spec.2.2
      let 𝒰 : Set (Set X) := insert (U α) (range fun β : Iio α ↦ (seq β.val).2)
      have h𝒰cnt : 𝒰.Countable := by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact (countable_range _).insert _
      have h𝒰o : ∀ W ∈ 𝒰, IsOpen W := by
        rintro W (rfl | ⟨β, rfl⟩)
        · exact hUo
        · exact (ih β.val (mem_Iio.1 β.property)).2.1
      have h𝒰p : ∀ W ∈ 𝒰, p ∈ W := by
        rintro W (rfl | ⟨β, rfl⟩)
        · exact hpU
        · exact (ih β.val (mem_Iio.1 β.property)).2.2.1
      have hx_ne : (B ∩ ⋂₀ 𝒰).Nonempty :=
        exists_mem_inter_sInter_of_countablyClosed hB_closed hpB_cl h𝒰cnt h𝒰o h𝒰p
      have hx_eq_rec : x α ∈ B ∩ ⋂₀ 𝒰 := by
        have h1 : x α = Classical.choose hx_ne := by
          change (seq α).1 = _
          rw [hseq_eq α]
          dsimp only [recStep]
          have h𝒰eq : insert (if h : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧
              Disjoint (closure V) (closure (range fun β : Iio α ↦ (seq β.val).1)) then
              Classical.choose h else Set.univ) (range fun β : Iio α ↦ (seq β.val).2) = 𝒰 := by
            simp only [𝒰, hU_def, hU_ex', ↓reduceDIte]
          simp only [h𝒰eq, hx_ne, ↓reduceDIte]
        rw [h1]
        exact Classical.choose_spec hx_ne
      refine ⟨hx_eq_rec.1, hUo, hpU, hUdisj, fun β hβα ↦ ?_⟩
      rcases eq_or_lt_of_le hβα with rfl | hlt
      · exact hx_eq_rec.2 (U β) (mem_insert (U β) _)
      · exact hx_eq_rec.2 (U β) (mem_insert_of_mem _ ⟨⟨β, mem_Iio.2 hlt⟩, rfl⟩)
  refine ⟨x, fun α ↦ ?_⟩
  have htail : x '' Ici α ⊆ closure (U α) := by
    rintro _ ⟨γ, hαγ, rfl⟩
    exact subset_closure ((hinv γ).2.2.2.2 α (mem_Ici.1 hαγ))
  exact (hinv α).2.2.2.1.symm.mono_right (closure_minimal htail isClosed_closure)

/-- In a compact Hausdorff separable completely normal space, failure of countable tightness
forces `2 ^ ℵ₁ ≤ 𝔠` (combining Arhangel'skiĭ's free-sequence theorem with Jones's lemma). -/
theorem compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] (hnt : ¬CountablyTightSpace X) :
    (2 : Cardinal.{0}) ^ aleph 1 ≤ 𝔠 := by
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have hx_not_cl : ∀ α : OmegaOne, x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := by
    intro α hmem
    have hsplit : x '' {β : OmegaOne | β ≠ α} = (x '' Iio α) ∪ (x '' Ioi α) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_union, mem_Iio, mem_Ioi]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_gt_of_ne hβα with hlt | hgt
        · exact Or.inl ⟨β, hlt, rfl⟩
        · exact Or.inr ⟨β, hgt, rfl⟩
      · rintro (⟨β, hlt, rfl⟩ | ⟨β, hgt, rfl⟩)
        · exact ⟨β, ne_of_lt hlt, rfl⟩
        · exact ⟨β, ne_of_gt hgt, rfl⟩
    rw [hsplit, closure_union] at hmem
    rcases hmem with hleft | hright
    · exact disjoint_left.1 (hx α) hleft (subset_closure ⟨α, mem_Ici.2 le_rfl, rfl⟩)
    · have hIoi : Ioi α = Ici (Order.succ α) := by
        ext β; simp only [mem_Ioi, mem_Ici]; exact Order.succ_le_iff.symm
      rw [hIoi] at hright
      exact disjoint_left.1 (hx (Order.succ α))
        (subset_closure ⟨α, mem_Iio.2 (Order.lt_succ α), rfl⟩) hright
  have hx_inj : Injective x := by
    intro α β hEq
    by_contra hne
    exact hx_not_cl β (subset_closure ⟨α, hne, hEq⟩)
  have hdisc : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    have hnot : x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := hx_not_cl α
    rw [isOpen_induced_iff]
    refine ⟨(closure (x '' {β : OmegaOne | β ≠ α}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext ⟨y, β, rfl⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    constructor
    · intro h
      by_contra hne
      exact h (subset_closure ⟨β, fun heq ↦ hne (Subtype.ext (congrArg x heq)), rfl⟩)
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      exact hnot
  have hmk : #(range x) = Cardinal.lift.{u, 0} (aleph 1) := by
    have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
    have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    simpa only [Cardinal.lift_id', hΩ] using h1
  have hbound : (2 : Cardinal.{u}) ^ #(range x) ≤ (𝔠 : Cardinal.{u}) :=
    two_pow_mk_le_continuum_of_completelyNormalSpace
  rw [hmk] at hbound
  have hlift : Cardinal.lift.{u, 0} ((2 : Cardinal.{0}) ^ aleph 1) ≤
      Cardinal.lift.{u, 0} (𝔠 : Cardinal.{0}) := by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using hbound
  exact Cardinal.lift_le.1 hlift

/-- Under `CH`, every separable completely normal compact Hausdorff space has countable tightness
(Nyikos–Soukup–Veličković via Arhangel'skiĭ's free-sequence theorem and Jones's lemma). -/
theorem ch_compact_t2_separable_completelyNormal_countablyTight {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X] [CompletelyNormalSpace X]
    (hCH : Cardinal.continuum.{0} = aleph 1) : CountablyTightSpace X := by
  by_contra hnt
  have hle :=
    compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum hnt
  rw [hCH] at hle
  exact (Cardinal.cantor (aleph 1)).not_ge hle

/-- The product of a hereditarily separable space with a countable space is hereditarily
separable (ZFC). -/
theorem hereditarilySeparable_prod_countable {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HereditarilySeparableSpace X] [Countable Y] :
    HereditarilySeparableSpace (X × Y) := ⟨fun S ↦ by
  classical
  have hslice : ∀ y : Y, ∃ D : Set S, D.Countable ∧
      {p : S | p.val.2 = y} ⊆ closure D := by
    intro y
    let A : Set X := {x : X | (x, y) ∈ S}
    have : SeparableSpace A := hX.out A
    obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
    let f : A → S := fun a ↦ ⟨(a.val, y), a.property⟩
    have hf : Continuous f :=
      Continuous.subtype_mk (continuous_subtypeVal.prodMk continuous_const) _
    refine ⟨f '' E, hEcnt.image f, ?_⟩
    rintro ⟨⟨x, y'⟩, hxy⟩ hy'
    change y' = y at hy'
    subst hy'
    have hxcl : (⟨x, hxy⟩ : A) ∈ closure E := hEdense _
    exact (image_closure_subset_closure_image hf) ⟨⟨x, hxy⟩, hxcl, rfl⟩
  choose D hDcnt hDcl using hslice
  let Dtot : Set S := ⋃ y : Y, D y
  have hDtot_cnt : Dtot.Countable := countable_iUnion hDcnt
  have hDtot_dense : Dense Dtot := fun p ↦
    closure_mono (subset_iUnion D p.val.2) (hDcl p.val.2 rfl)
  exact ⟨⟨Dtot, hDtot_cnt, hDtot_dense⟩⟩⟩

/-- The product of two scattered spaces is scattered (ZFC). -/
theorem scatteredSpace_prod {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : ScatteredSpace X] [hY : ScatteredSpace Y] : ScatteredSpace (X × Y) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  obtain ⟨x₀, hx₀mem, U, hU, hUx₀⟩ :=
    scatteredSpace_iff_exists_isolated.1 hX (Prod.fst '' S) (hSne.image Prod.fst)
  let Sy : Set Y := {y : Y | (x₀, y) ∈ S}
  have hSyne : Sy.Nonempty := by
    rcases hx₀mem with ⟨⟨x, y⟩, hxy, rfl⟩
    exact ⟨y, hxy⟩
  obtain ⟨y₀, hy₀mem, V, hV, hVy₀⟩ := scatteredSpace_iff_exists_isolated.1 hY Sy hSyne
  refine ⟨(x₀, y₀), hy₀mem, U ×ˢ V, prod_mem_nhds hU hV, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨hxU, hyV⟩, hxyS⟩
  have hx_eq : x = x₀ := hUx₀ ⟨hxU, ⟨(x, y), hxyS, rfl⟩⟩
  subst hx_eq
  have hy_eq : y = y₀ := hVy₀ ⟨hyV, hxyS⟩
  subst hy_eq
  rfl

end CompactHausdorff

/-! ## Part 2: `OnePointTodorcevicStrongS × OnePoint ℕ` under `𝔟 = ℵ₁` -/

namespace TodorcevicStrongSProdSeq

/-- The product `OnePointTodorcevicStrongS × OnePoint ℕ`, closing `Sep ∧ Sc ∧ hSep ∧ FU ∧ ¬T₅*`
under `𝔟 = ℵ₁`. -/
def Space : Type := OnePointTodorcevicStrongS × OnePoint ℕ

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem compactSpace : CompactSpace Space :=
  inferInstanceAs (CompactSpace (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem t2Space (hb : CardinalCharacteristics.boundingNumber = aleph 1) : T2Space Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  exact inferInstanceAs (T2Space (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem nonempty : Nonempty Space := ⟨(∞, ∞)⟩

theorem nontrivial : Nontrivial Space :=
  ⟨⟨(∞, ∞), (∞, ((0 : ℕ) : OnePoint ℕ)),
    fun h ↦ OnePoint.infty_ne_coe 0 (congrArg Prod.snd h)⟩⟩

theorem scatteredSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ScatteredSpace Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have hScX : ScatteredSpace OnePointTodorcevicStrongS := by
    rw [scatteredSpace_iff_exists_isolated]
    intro S hSne
    by_cases hsub : (S ∩ range ((↑) : TodorcevicStrongSSpace → OnePointTodorcevicStrongS)).Nonempty
    · let T : Set TodorcevicStrongSSpace := ((↑) : _ → OnePointTodorcevicStrongS) ⁻¹' S
      have hTne : T.Nonempty := by
        rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
      obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
        scatteredSpace_iff_exists_isolated.1 TodorcevicStrongSSpace.scatteredSpace T hTne
      obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
      refine ⟨(x₀ : OnePointTodorcevicStrongS), hx₀T,
        ((↑) : _ → OnePointTodorcevicStrongS) '' W,
        ((OnePoint.isOpen_iff_of_notMem
            (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
            (by simpa [preimage_image_eq _ OnePoint.coe_injective] using hWo)).mem_nhds
            ⟨x₀, hx₀W, rfl⟩, ?_⟩
      rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
      exact congrArg ((↑) : _ → OnePointTodorcevicStrongS) (hUsub ⟨hWU hxW, hxS⟩)
    · have hSinf : S = {∞} := by
        ext z
        constructor
        · intro hz
          cases z with
          | none => rfl
          | some x => exact False.elim (hsub ⟨(x : OnePointTodorcevicStrongS), hz, x, rfl⟩)
        · rintro rfl
          obtain ⟨z, hz⟩ := hSne
          cases z with
          | none => exact hz
          | some x => exact False.elim (hsub ⟨(x : OnePointTodorcevicStrongS), hz, x, rfl⟩)
      subst hSinf
      exact ⟨∞, rfl, Set.univ, univ_mem, by simp⟩
  have hScN : ScatteredSpace (OnePoint ℕ) := by
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    exact CompactHausdorff.compact_t2_countable_scattered
  exact CompactHausdorff.scatteredSpace_prod

theorem zeroDimensionalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ZeroDimensionalSpace Space := by
  have := compactSpace
  have := t2Space hb
  have := scatteredSpace hb
  have : TotallyDisconnectedSpace Space := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace Space := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem hereditarilySeparableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace Space := by
  have := onePoint_todorcevicStrongS_hereditarilySeparable hb
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact CompactHausdorff.hereditarilySeparable_prod_countable

theorem separableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    SeparableSpace Space := by
  have hhs := hereditarilySeparableSpace hb
  have : SeparableSpace (Set.univ : Set Space) := hhs.out Set.univ
  exact (Homeomorph.Set.univ Space).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ Space).continuous

/-- Helper: if `C ⊆ TodorcevicStrongSSpace` is coordinatewise bounded by `g : ℕ → ℕ`, then `C` is
countable. -/
private theorem countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {C : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ x ∈ C, ∀ k : ℕ, TodorcevicStrongS.chosenScale x k ≤ g k) :
    C.Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hexβ : ∃ β : OmegaOne, ¬ (f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  have hsub : ∀ α : OmegaOne, α ∈ C → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge (mem_Iic.not.1 hgt)
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hg α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- First-countable neighbourhood basis for `OnePoint ℕ` at `∞`. -/
private theorem hasBasis_nhds_infty_onePointNat :
    (𝓝 (∞ : OnePoint ℕ)).HasBasis (fun _ : ℕ ↦ True)
      (fun m ↦ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < m})ᶜ) := by
  refine ⟨fun s ↦ ?_⟩
  constructor
  · intro hs
    obtain ⟨K, ⟨_, hKk⟩, hKs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hs
    have hfin : K.Finite := isCompact_iff_finite.1 hKk
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, trivial, ?_⟩
    rintro (_ | k) hk
    · exact hKs (Or.inr rfl)
    · apply hKs
      refine Or.inl ⟨k, fun hkK ↦ hk ⟨k, Nat.lt_succ_of_le (hN hkK), rfl⟩, rfl⟩
  · rintro ⟨m, _, hms⟩
    refine Filter.mem_of_superset ?_ hms
    exact (((Set.finite_lt_nat m).image _).isClosed.isOpen_compl).mem_nhds
      (by rintro ⟨k, _, hk⟩; exact OnePoint.coe_ne_infty k hk)

/-- `OnePoint ℕ` is first countable. -/
private theorem firstCountable_onePointNat : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | infty => exact hasBasis_nhds_infty_onePointNat.isCountablyGenerated
  | coe n =>
    have : 𝓝 ((n : ℕ) : OnePoint ℕ) = pure ((n : ℕ) : OnePoint ℕ) :=
      (isOpen_singleton_iff_nhds_eq_pure _).1
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    rw [this]; infer_instance

/-- Under `𝔟 = ℵ₁`, `OnePointTodorcevicStrongS × OnePoint ℕ` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace Space := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  have : T2Space X := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  have : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  have hfcN : FirstCountableTopology (OnePoint ℕ) := firstCountable_onePointNat
  have hfuX : FrechetUrysohnSpace OnePointTodorcevicStrongS :=
    onePoint_todorcevicStrongS_frechetUrysohn hb
  refine ⟨fun A p hp ↦ ?_⟩
  rcases p with ⟨x, y⟩
  cases x with
  | some x₀ =>
    have hcgX : (𝓝 (x₀ : OnePoint X)).IsCountablyGenerated := by
      have : Filter.map ((↑) : X → OnePoint X) (𝓝 x₀) = 𝓝 (x₀ : OnePoint X) :=
        (OnePoint.isOpenEmbedding_coe.map_nhds_eq x₀)
      rw [← this]; infer_instance
    have hcg : (𝓝 ((x₀ : OnePoint X), y)).IsCountablyGenerated := by
      rw [nhds_prod_eq]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 ((x₀ : OnePoint X), y))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hp (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨a, haA, hU.tendsto_right_iff.2 fun n _ ↦
      eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    cases y with
    | coe n =>
      -- `{coe n}` is open in `OnePoint ℕ`, so reduce to `OnePointTodorcevicStrongS`.
      let An : Set OnePointTodorcevicStrongS := {z | (z, ((n : ℕ) : OnePoint ℕ)) ∈ A}
      have hinf_cl : (∞ : OnePoint X) ∈ closure An := by
        rw [mem_closure_iff]
        intro U hUo hinfU
        have hVo : IsOpen ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
          (OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _)
        obtain ⟨⟨z, w⟩, ⟨hzU, hw⟩, hzwA⟩ :=
          mem_closure_iff.1 hp (U ×ˢ {((n : ℕ) : OnePoint ℕ)}) (hUo.prod hVo) ⟨hinfU, rfl⟩
        have hwn : w = ((n : ℕ) : OnePoint ℕ) := hw
        subst hwn
        exact ⟨z, hzU, hzwA⟩
      obtain ⟨s, hsAn, hstend⟩ := hfuX.closure_subset_seqClosure An hinf_cl
      exact ⟨fun k ↦ (s k, ((n : ℕ) : OnePoint ℕ)), hsAn, hstend.prodMk_nhds tendsto_const_nhds⟩
    | infty =>
      -- Main case: `(∞, ∞) ∈ closure A`.
      by_cases hinf_pt : ((∞ : OnePoint X), (∞ : OnePoint ℕ)) ∈ A
      · exact ⟨fun _ ↦ (∞, ∞), fun _ ↦ hinf_pt, tendsto_const_nhds⟩
      by_cases hslice_N : ∀ m : ℕ, ∃ k ≥ m, ((∞ : OnePoint X), ((k : ℕ) : OnePoint ℕ)) ∈ A
      · choose k hkm hkA using hslice_N
        refine ⟨fun m ↦ (∞, ((k m : ℕ) : OnePoint ℕ)), hkA,
          tendsto_const_nhds.prodMk_nhds ?_⟩
        refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
        filter_upwards [eventually_ge_atTop M] with m hm
        rintro ⟨j, hjM, hjEq⟩
        have hjM' : j < M := hjM
        have : j = k m := OnePoint.coe_injective hjEq
        have hkm' := hkm m
        omega
      by_cases hslice_X : (∞ : OnePoint X) ∈ closure {z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A}
      · obtain ⟨s, hsA, hstend⟩ := hfuX.closure_subset_seqClosure _ hslice_X
        exact ⟨fun k ↦ (s k, ∞), hsA, hstend.prodMk_nhds tendsto_const_nhds⟩
      push Not at hslice_N
      obtain ⟨M₀, hM₀⟩ := hslice_N
      have hnot_cl : ({z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A})ᶜ ∈ 𝓝 (∞ : OnePoint X) :=
        mem_nhds_iff.2 ⟨(closure {z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A})ᶜ,
          compl_subset_compl.2 subset_closure, isClosed_closure.isOpen_compl, hslice_X⟩
      obtain ⟨K₀, ⟨hK₀c, hK₀k⟩, hK₀sub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hnot_cl
      -- For `m : ℕ`, define `B m := {a : X | ∃ j ≥ max m M₀, (↑a, ↑j) ∈ A}`.
      let B : ℕ → Set X := fun m ↦
        {a : X | ∃ j ≥ max m M₀, ((a : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A}
      have hB_anti : Antitone B := fun m₁ m₂ hle a ⟨j, hj, ha⟩ ↦
        ⟨j, (max_le_max_right M₀ hle).trans hj, ha⟩
      have hB_not_compact : ∀ (m : ℕ) (K : Set X), IsClosed K → IsCompact K →
          ∃ a ∈ B m, a ∉ K := by
        intro m K hKc hKk
        have hU1 : ((↑) '' (K ∪ K₀)ᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc.union hK₀c, hKk.union hK₀k⟩
        have hU2 : (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < max m M₀})ᶜ ∈ 𝓝 ∞ :=
          hasBasis_nhds_infty_onePointNat.mem_of_mem trivial
        have hnhd : (((↑) '' (K ∪ K₀)ᶜ ∪ {∞}) ×ˢ
            (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < max m M₀})ᶜ : Set Space) ∈ 𝓝 (∞, ∞) :=
          prod_mem_nhds hU1 hU2
        obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzwA⟩ := mem_closure_iff_nhds.1 hp _ hnhd
        rcases hz with ⟨a, haKK₀, rfl⟩ | rfl
        · cases w with
          | infty =>
            have haK₀ : a ∉ K₀ := fun h ↦ haKK₀ (Or.inr h)
            exact False.elim (hK₀sub (Or.inl ⟨a, haK₀, rfl⟩) hzwA)
          | coe j =>
            have hj : max m M₀ ≤ j := by
              by_contra hlt; push Not at hlt; exact hw ⟨j, hlt, rfl⟩
            exact ⟨a, ⟨j, hj, hzwA⟩, fun haK ↦ haKK₀ (Or.inl haK)⟩
        · cases w with
          | infty => exact False.elim (hinf_pt hzwA)
          | coe j =>
            have hj : max m M₀ ≤ j := by
              by_contra hlt; push Not at hlt; exact hw ⟨j, hlt, rfl⟩
            exact False.elim (hM₀ j ((le_max_right m M₀).trans hj) hzwA)
      -- Split on whether some coordinate `f · k` is unbounded on every tail `B m`.
      by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B m, m ≤ f a k
      · obtain ⟨k, hk⟩ := hunb
        choose a haB ham using hk
        have hj_ex : ∀ m : ℕ, ∃ j ≥ max m M₀,
            ((a m : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A := haB
        choose j hjm hjA using hj_ex
        refine ⟨fun m ↦ ((a m : OnePoint X), ((j m : ℕ) : OnePoint ℕ)), hjA, ?_⟩
        refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_).prodMk_nhds ?_
        · have hcont : Continuous (fun z : X ↦ f z k) :=
            (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
          have hfin : ((fun z : X ↦ f z k) '' K).Finite :=
            (hK.2.image hcont).finite_of_discrete
          obtain ⟨M, hM⟩ := hfin.bddAbove
          filter_upwards [eventually_ge_atTop (M + 1)] with m hm
          refine Or.inl ⟨a m, fun haK ↦ ?_, rfl⟩
          have hle : f (a m) k ≤ M := hM ⟨a m, haK, rfl⟩
          have hge : m ≤ f (a m) k := ham m
          omega
        · refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
          filter_upwards [eventually_ge_atTop M] with m hm
          rintro ⟨r, hrM, hrEq⟩
          have hrM' : r < M := hrM
          have : r = j m := OnePoint.coe_injective hrEq
          have h1 : m ≤ j m := (le_max_left m M₀).trans (hjm m)
          omega
      · push Not at hunb
        choose g hg using hunb
        let C : Set X := ⋂ m : ℕ, closure (B m)
        have hC_bd : ∀ z ∈ C, ∀ k : ℕ, f z k ≤ g k := by
          intro z hz k
          have hzcl : z ∈ closure (B (g k)) := mem_iInter.1 hz (g k)
          have hcont : Continuous (fun w : X ↦ f w k) :=
            (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
          have hclosed : IsClosed {w : X | f w k ≤ g k} :=
            (isClosed_discrete {r : ℕ | r ≤ g k}).preimage hcont
          exact closure_minimal (fun a ha ↦ (hg k a ha).le) hclosed hzcl
        have hC_cnt : C.Countable := countable_of_coord_bounded hb hC_bd
        have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
        -- Cover `C` by an increasing sequence of compact open sets `K n`.
        have hK_ex : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (∀ n, IsOpen (K n)) ∧
            Monotone K ∧ C ⊆ ⋃ n : ℕ, K n := by
          by_cases hCe : C = ∅
          · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ ↦ isOpen_empty,
              fun _ _ _ ↦ Subset.rfl, by simp [hCe]⟩
          have hCne : C.Nonempty := Set.ne_empty_iff_nonempty.1 hCe
          have : Countable C := hC_cnt.to_subtype
          have : Nonempty C := hCne.to_subtype
          obtain ⟨e, he⟩ := exists_surjective_nat C
          let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
          refine ⟨fun n ↦ ⋃ k ≤ n, U k,
            fun n ↦ (finite_le_nat n).isCompact_biUnion fun k _ ↦ (hbasis (e k).val 0).2.1,
            fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hbasis (e k).val 0).2.2.isOpen,
            fun n₁ n₂ hle z hz ↦ by
              obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 hz
              exact mem_iUnion₂.2 ⟨k, le_trans hk hle, hzk⟩,
            fun z hz ↦ ?_⟩
          obtain ⟨k, hk⟩ := he ⟨z, hz⟩
          have hval : (e k).val = z := congrArg Subtype.val hk
          exact mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨k, le_rfl,
            hval ▸ TodorcevicStrongS.self_mem_basicSet f f (e k).val 0⟩⟩
        obtain ⟨K, hKk, hKo, hKmono, hCcov⟩ := hK_ex
        have hpick : ∀ n : ℕ, ∃ a ∈ B n, a ∉ K n := fun n ↦
          hB_not_compact n (K n) (hKk n).isClosed (hKk n)
        choose a haB haK using hpick
        have hj_ex : ∀ n : ℕ, ∃ j ≥ max n M₀,
            ((a n : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A := haB
        choose j hjn hjA using hj_ex
        refine ⟨fun n ↦ ((a n : OnePoint X), ((j n : ℕ) : OnePoint ℕ)), hjA, ?_⟩
        refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_).prodMk_nhds ?_
        · have hLC : IsCompact (L ∩ C) :=
            hL.2.inter_right (isClosed_iInter fun _ ↦ isClosed_closure)
          obtain ⟨F, hF⟩ := hLC.elim_finite_subcover K hKo (inter_subset_right.trans hCcov)
          let N : ℕ := F.sup id
          have hLCsub : L ∩ C ⊆ K N := fun z hz ↦ by
            obtain ⟨r, hrF, hzr⟩ := mem_iUnion₂.1 (hF hz)
            exact hKmono (Finset.le_sup (f := id) hrF) hzr
          -- `L \ K N` is compact and disjoint from `⋂ m, closure (B m)`, so disjoint from some
          -- `closure (B M)`.
          have hdiff_k : IsCompact (L \ K N) := hL.2.diff (hKo N)
          have hdiff_cov : L \ K N ⊆ ⋃ m : ℕ, (closure (B m))ᶜ := fun z ⟨hzL, hzK⟩ ↦ by
            by_contra hnot
            simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
            exact hzK (hLCsub ⟨hzL, mem_iInter.2 hnot⟩)
          obtain ⟨G, hG⟩ := hdiff_k.elim_finite_subcover (fun m ↦ (closure (B m))ᶜ)
            (fun _ ↦ isClosed_closure.isOpen_compl) hdiff_cov
          let M : ℕ := G.sup id
          filter_upwards [eventually_ge_atTop (max N M)] with n hn
          refine Or.inl ⟨a n, fun haL ↦ ?_, rfl⟩
          have haKN : a n ∉ K N := fun h ↦ haK n (hKmono ((le_max_left N M).trans hn) h)
          obtain ⟨m, hmG, ham⟩ := mem_iUnion₂.1 (hG ⟨haL, haKN⟩)
          have hm_le : m ≤ n := (Finset.le_sup (f := id) hmG).trans ((le_max_right N M).trans hn)
          exact ham (subset_closure (hB_anti hm_le (haB n)))
        · refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
          filter_upwards [eventually_ge_atTop M] with n hn
          rintro ⟨r, hrM, hrEq⟩
          have hrM' : r < M := hrM
          have : r = j n := OnePoint.coe_injective hrEq
          have h1 : n ≤ j n := (le_max_left n M₀).trans (hjn n)
          omega

theorem not_completelyNormalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬CompletelyNormalSpace Space := by
  intro hcn
  have : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  have : CompletelyNormalSpace (OnePointTodorcevicStrongS × OnePoint ℕ) := hcn
  have hinf : ¬Finite (OnePoint ℕ) := by
    have : Infinite (OnePoint ℕ) :=
      Infinite.of_injective ((↑) : ℕ → OnePoint ℕ) OnePoint.coe_injective
    exact fun h ↦ @not_finite (OnePoint ℕ) this h
  have hpn : PerfectlyNormalSpace OnePointTodorcevicStrongS :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf
  have hfc : FirstCountableTopology OnePointTodorcevicStrongS := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hpn.closed_gdelta (isClosed_singleton (x := x))
    -- Compact Hausdorff with `G_δ` point is first countable at `x`.
    have hnt : ∀ W ∈ 𝒲, x ∈ W := fun W hW ↦ by
      have : x ∈ ⋂₀ 𝒲 := h𝒲eq ▸ rfl
      exact this W hW
    have hshr : ∀ W : 𝒲, ∃ V : Set OnePointTodorcevicStrongS,
        IsOpen V ∧ x ∈ V ∧ closure V ⊆ W.val := fun W ↦ by
      obtain ⟨K, hKnhd, hKc, hKW⟩ :=
        exists_mem_nhds_isClosed_subset ((h𝒲o W.val W.property).mem_nhds (hnt W.val W.property))
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
      exact ⟨V, hVo, hxV, (closure_minimal hVK hKc).trans hKW⟩
    choose V hVo hxV hVcl using hshr
    have : Countable 𝒲 := h𝒲cnt.to_subtype
    let ℬ : Set (Set OnePointTodorcevicStrongS) :=
      range fun F : Finset 𝒲 ↦ ⋂ W ∈ F, V W
    have hℬcnt : ℬ.Countable := countable_range _
    have hℬbasis : (𝓝 x).HasBasis (· ∈ ℬ) id := by
      refine ⟨fun s ↦ ?_⟩
      constructor
      · intro hs
        obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
        have hK : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
        have hcov : Uᶜ ⊆ ⋃ W : 𝒲, (closure (V W))ᶜ := fun y hy ↦ by
          have hyx : y ≠ x := fun h ↦ hy (h ▸ hxU)
          have hnot : y ∉ ⋂₀ 𝒲 := by rw [← h𝒲eq]; exact hyx
          simp only [mem_sInter, not_forall] at hnot
          obtain ⟨W, hW, hyW⟩ := hnot
          exact mem_iUnion.2 ⟨⟨W, hW⟩, fun hcl ↦ hyW (hVcl ⟨W, hW⟩ hcl)⟩
        obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun W : 𝒲 ↦ (closure (V W))ᶜ)
          (fun _ ↦ isClosed_closure.isOpen_compl) hcov
        refine ⟨⋂ W ∈ F, V W, ⟨F, rfl⟩, fun y hy ↦ hUs ?_⟩
        by_contra hyU
        obtain ⟨W, hWF, hyW⟩ := mem_iUnion₂.1 (hF hyU)
        exact hyW (subset_closure (mem_iInter₂.1 hy W hWF))
      · rintro ⟨_, ⟨F, rfl⟩, hsub⟩
        exact Filter.mem_of_superset
          ((isOpen_biInter_finset fun W _ ↦ hVo W).mem_nhds
            (mem_iInter₂.2 fun W _ ↦ hxV W)) hsub
    exact (Filter.HasCountableBasis.mk hℬbasis hℬcnt).isCountablyGenerated
  exact onePoint_todorcevicStrongS_not_firstCountable hb hfc

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  change #(OnePointTodorcevicStrongS × OnePoint ℕ) ≤ 𝔠
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : #OnePointTodorcevicStrongS ≤ 𝔠 :=
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have h2 : #(OnePoint ℕ) ≤ 𝔠 := (Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
  exact (mul_le_mul' h1 h2).trans (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem not_firstCountableTopology (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology Space := fun hfc ↦ by
  have : FirstCountableTopology (OnePointTodorcevicStrongS × OnePoint ℕ) := hfc
  have hemb : IsEmbedding (fun x : OnePointTodorcevicStrongS ↦ (x, (∞ : OnePoint ℕ))) :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact onePoint_todorcevicStrongS_not_firstCountable hb hemb.isInducing.firstCountableTopology

theorem weightAtMostContinuum (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum Space := by
  have := compactSpace
  have := t2Space hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

end TodorcevicStrongSProdSeq

end TopologyByExample
