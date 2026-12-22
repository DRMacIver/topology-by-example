/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Cellularity and cardinality of σ-compact and Lindelöf extremally disconnected spaces under CH

This module extends `CompactEDCardinality` in two directions under the continuum hypothesis:

* `ccc_of_ch_sigmaCompact_extremallyDisconnected_cardinality`: under CH, every σ-compact
  extremally disconnected space of cardinality at most `2 ^ 𝔠` satisfies the countable chain
  condition. Any uncountable disjoint family of nonempty open sets has an uncountable subfamily
  meeting a single compact piece `K n`, where ultrafilter limits separate all `2 ^ (2 ^ ℵ₁)`
  ultrafilters on the subfamily.
* `ccc_of_ch_lindelof_extremallyDisconnected_cardinality_c`: under CH, every Lindelöf
  extremally disconnected space of cardinality at most `𝔠` satisfies the countable chain
  condition. Indexing an uncountable disjoint open family by the binary tree `⋃ α < ω₁, α → Bool`
  (which has size `ℵ₁` under CH), each of the `2 ^ ℵ₁ = 2 ^ 𝔠` branches acquires a complete
  accumulation point separated from every other branch by disjoint open closures.
* `ccc_of_ch_lindelof_extremallyDisconnected_cardinality_2_to_c`: under CH, the same conclusion
  holds for every Lindelöf extremally disconnected space of cardinality at most `2 ^ 𝔠`. Using a
  countably independent family of `2 ^ ℵ₁ = 2 ^ 𝔠` subsets of a size-`ℵ₁` index set, each sign
  pattern gives a nonempty intersection of closures of unions of disjoint open sets, and extremal
  disconnectedness separates all `2 ^ (2 ^ 𝔠)` points.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample

universe u

/-- In a σ-compact extremally disconnected space, an uncountable pairwise disjoint family of
nonempty open sets produces an injection from `Ultrafilter S'` for an uncountable subfamily `S'`. -/
theorem exists_uncountable_ultrafilter_le_of_sigmaCompact_ed {X : Type u} [TopologicalSpace X]
    [SigmaCompactSpace X] [ExtremallyDisconnected X] {S : Set (Set X)}
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) (hunc : ¬S.Countable) :
    ∃ (S' : Set S), ¬S'.Countable ∧ #(Ultrafilter S') ≤ #X := by
  classical
  choose f hf using fun i : S ↦ (ho i i.property).2
  have hcov : ∀ i : S, ∃ n : ℕ, f i ∈ compactCovering X n := fun i ↦ by
    have : f i ∈ ⋃ n : ℕ, compactCovering X n := by
      rw [iUnion_compactCovering]; exact mem_univ _
    exact mem_iUnion.mp this
  choose idx hidx using hcov
  have hex : ∃ n : ℕ, ¬({i : S | idx i = n}).Countable := by
    by_contra hall
    push Not at hall
    have huniv : (Set.univ : Set S).Countable := by
      have heq : (Set.univ : Set S) = ⋃ n : ℕ, {i : S | idx i = n} := by
        ext i; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨idx i, rfl⟩
      rw [heq]
      exact countable_iUnion hall
    exact hunc (countable_coe_iff.mp (Set.countable_univ_iff.mp huniv))
  obtain ⟨N, hNunc⟩ := hex
  let S' : Set S := {i : S | idx i = N}
  have hK : IsCompact (compactCovering X N) := isCompact_compactCovering X N
  have hlim_ex : ∀ p : Ultrafilter S',
      ∃ x ∈ compactCovering X N, (p.map (fun i : S' ↦ f i.val) : Filter X) ≤ 𝓝 x := fun p ↦ by
    apply hK.ultrafilter_le_nhds
    rw [Filter.le_principal_iff]
    exact Filter.mem_map.mpr (Filter.univ_mem' fun i ↦ i.property ▸ hidx i.val)
  choose g hgK hg using hlim_ex
  let U (A : Set S') : Set X := ⋃ i ∈ A, i.val.val
  have hopen (A : Set S') : IsOpen (U A) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (ho i.val i.val.property).1
  have hlim (p : Ultrafilter S') {A : Set S'} (ha : A ∈ p) : g p ∈ closure (U A) := by
    rw [mem_closure_iff]
    intro V hVo hxV
    have hm : (fun i : S' ↦ f i.val) ⁻¹' V ∈ p := hg p (hVo.mem_nhds hxV)
    obtain ⟨i, hiV, hiA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hm ha)
    exact ⟨f i.val, hiV, mem_iUnion₂.mpr ⟨i, hiA, hf i.val⟩⟩
  have hsep (A : Set S') : Disjoint (closure (U A)) (closure (U Aᶜ)) := by
    refine ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen ?_ (hopen A) (hopen Aᶜ)
    rw [Set.disjoint_left]
    intro x h₁ h₂
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h₁
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h₂
    have hne : i.val.val ≠ j.val.val := fun h ↦
      hj (Subtype.ext (Subtype.ext h) ▸ hi)
    exact Set.disjoint_left.mp (hd i.val.property j.val.property hne) hxi hxj
  refine ⟨S', hNunc, mk_le_of_injective (f := g) fun p q he ↦ ?_⟩
  have aux (p q : Ultrafilter S') (he : g p = g q) (A : Set S') (hp : A ∈ p) : A ∈ q := by
    by_contra hn
    exact Set.disjoint_left.mp (hsep A) (he ▸ hlim p hp : g q ∈ closure (U A))
      (hlim q (Ultrafilter.compl_mem_iff_notMem.mpr hn))
  ext A
  exact ⟨aux p q he A, aux q p he.symm A⟩

/-- Under CH, every σ-compact extremally disconnected space of size at most `2 ^ 𝔠` satisfies the
countable chain condition. -/
theorem ccc_of_ch_sigmaCompact_extremallyDisconnected_cardinality {X : Type u} [TopologicalSpace X]
    [SigmaCompactSpace X] [ExtremallyDisconnected X]
    (ch : continuum.{0} = aleph.{0} 1) (hX : #X ≤ 2 ^ 𝔠) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  by_contra hunc
  obtain ⟨S', hS'unc, hle⟩ := exists_uncountable_ultrafilter_le_of_sigmaCompact_ed ho hd hunc
  have hS' : ℵ₁ ≤ #S' :=
    aleph_one_le_iff.mpr (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
  have : Infinite S' := aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans hS')
  have hch : (𝔠 : Cardinal.{u}) ≤ #S' := by
    have he : (𝔠 : Cardinal.{u}) = aleph 1 := by
      simpa using congrArg Cardinal.lift.{u, 0} ch
    exact he.trans_le hS'
  have h := hle.trans hX
  rw [mk_ultrafilter_of_infinite] at h
  exact (cantor (2 ^ (𝔠 : Cardinal.{u}))).not_ge
    ((power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hch)).trans h)

/-- Under CH, every Lindelöf extremally disconnected space of size at most `𝔠` satisfies the
countable chain condition. -/
theorem ccc_of_ch_lindelof_extremallyDisconnected_cardinality_c {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] [ExtremallyDisconnected X]
    (ch : continuum.{0} = aleph.{0} 1) (hX : #X ≤ 𝔠) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S ho hd
  by_contra hunc
  let T : Type := Σ α : OmegaOne, (Iio α → Bool)
  have hT_le : #T ≤ ℵ₁ := by
    rw [mk_sigma]
    have hlevel : ∀ α : OmegaOne, #(Iio α → Bool) ≤ ℵ₁ := fun α ↦ by
      rw [mk_arrow, mk_bool]
      simp only [lift_id]
      have hcnt : #(Iio α) ≤ ℵ₀ := mk_le_aleph0_iff.mpr (OmegaOne.countable_Iio α).to_subtype
      calc (2 : Cardinal.{0}) ^ #(Iio α) ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hcnt
        _ = 𝔠 := two_power_aleph0
        _ = ℵ₁ := ch
    exact (Cardinal.sum_le_sum _ _ hlevel).trans (by
      rw [Cardinal.sum_const, OrdinalCardinalities.omegaOne]
      simp only [lift_id]
      exact mul_le_of_le (aleph0_le_aleph 1) le_rfl le_rfl)
  have hS_ge : Cardinal.lift.{u} (ℵ₁ : Cardinal.{0}) ≤ #S := by
    have : ℵ₁ ≤ #S :=
      aleph_one_le_iff.mpr (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
    simpa using this
  have hTS : Cardinal.lift.{u} #T ≤ #S := (Cardinal.lift_le.mpr hT_le).trans hS_ge
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).mp hTS
  let U : T → Set X := fun t ↦ (emb (ULift.up t)).val
  have hUo : ∀ t, IsOpen (U t) := fun t ↦ (ho _ (emb (ULift.up t)).property).1
  have hUne : ∀ t, (U t).Nonempty := fun t ↦ (ho _ (emb (ULift.up t)).property).2
  have hUdisj : ∀ t₁ t₂, t₁ ≠ t₂ → Disjoint (U t₁) (U t₂) := fun t₁ t₂ hne ↦ by
    have hne' : U t₁ ≠ U t₂ := fun h ↦ hne (ULift.up.inj (emb.injective (Subtype.ext h)))
    exact hd (emb (ULift.up t₁)).property (emb (ULift.up t₂)).property hne'
  choose x hx using hUne
  have hacc : ∀ b : OmegaOne → Bool,
      ∃ p : X, ∀ W : Set X, IsOpen W → p ∈ W →
        ¬({α : OmegaOne | x ⟨α, fun β ↦ b β.val⟩ ∈ W}).Countable := fun b ↦ by
    by_contra hnone
    push Not at hnone
    choose W hWo hpW hWcnt using hnone
    have hcov : (Set.univ : Set X) ⊆ ⋃ p : X, W p := fun p _ ↦ mem_iUnion.mpr ⟨p, hpW p⟩
    obtain ⟨C, hCcnt, hCcov⟩ := isLindelof_univ.elim_countable_subcover W hWo hcov
    have hall : (Set.univ : Set OmegaOne).Countable := by
      have hsub : (Set.univ : Set OmegaOne) ⊆
          ⋃ p ∈ C, {α : OmegaOne | x ⟨α, fun β ↦ b β.val⟩ ∈ W p} := fun α _ ↦ by
        obtain ⟨p, hpC, hxp⟩ := mem_iUnion₂.mp (hCcov (mem_univ (x ⟨α, fun β ↦ b β.val⟩)))
        exact mem_iUnion₂.mpr ⟨p, hpC, hxp⟩
      exact (hCcnt.biUnion fun p _ ↦ hWcnt p).mono hsub
    have hle : #OmegaOne ≤ ℵ₀ := mk_le_aleph0_iff.mpr (Set.countable_univ_iff.mp hall)
    rw [OrdinalCardinalities.omegaOne] at hle
    exact not_lt_of_ge hle aleph0_lt_aleph_one
  choose acc hacc using hacc
  have hacc_inj : Function.Injective acc := fun b₁ b₂ heq ↦ by
    by_contra hne
    have hex : ∃ α₀ : OmegaOne, b₁ α₀ ≠ b₂ α₀ := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨α₀, hα₀⟩ := hex
    let W₁ : Set X := ⋃ (α : OmegaOne) (_ : α₀ < α), U ⟨α, fun β ↦ b₁ β.val⟩
    let W₂ : Set X := ⋃ (α : OmegaOne) (_ : α₀ < α), U ⟨α, fun β ↦ b₂ β.val⟩
    have hW₁o : IsOpen W₁ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hUo _
    have hW₂o : IsOpen W₂ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hUo _
    have hW12 : Disjoint W₁ W₂ := by
      rw [Set.disjoint_left]
      intro z hz1 hz2
      obtain ⟨α₁, hα₁, hz1'⟩ := mem_iUnion₂.mp hz1
      obtain ⟨α₂, hα₂, hz2'⟩ := mem_iUnion₂.mp hz2
      have hneT : (⟨α₁, fun β ↦ b₁ β.val⟩ : T) ≠ ⟨α₂, fun β ↦ b₂ β.val⟩ := fun h ↦ by
        rcases Sigma.mk.inj_iff.mp h with ⟨rfl, hfun⟩
        have hfun' := eq_of_heq hfun
        exact hα₀ (congrFun hfun' ⟨α₀, hα₁⟩)
      exact Set.disjoint_left.mp (hUdisj _ _ hneT) hz1' hz2'
    have hcl1 : acc b₁ ∈ closure W₁ := by
      rw [mem_closure_iff]
      intro V hVo hpV
      have huncV := hacc b₁ V hVo hpV
      have hexα : ∃ α : OmegaOne, α₀ < α ∧ x ⟨α, fun β ↦ b₁ β.val⟩ ∈ V := by
        by_contra hno; push Not at hno
        have hsub : {α : OmegaOne | x ⟨α, fun β ↦ b₁ β.val⟩ ∈ V} ⊆ Iic α₀ := fun α hα ↦
          le_of_not_gt fun hgt ↦ hno α hgt hα
        exact huncV ((OmegaOne.countable_Iic α₀).mono hsub)
      obtain ⟨α, hα, hxV⟩ := hexα
      exact ⟨x ⟨α, fun β ↦ b₁ β.val⟩, hxV, mem_iUnion₂.mpr ⟨α, hα, hx _⟩⟩
    have hcl2 : acc b₂ ∈ closure W₂ := by
      rw [mem_closure_iff]
      intro V hVo hpV
      have huncV := hacc b₂ V hVo hpV
      have hexα : ∃ α : OmegaOne, α₀ < α ∧ x ⟨α, fun β ↦ b₂ β.val⟩ ∈ V := by
        by_contra hno; push Not at hno
        have hsub : {α : OmegaOne | x ⟨α, fun β ↦ b₂ β.val⟩ ∈ V} ⊆ Iic α₀ := fun α hα ↦
          le_of_not_gt fun hgt ↦ hno α hgt hα
        exact huncV ((OmegaOne.countable_Iic α₀).mono hsub)
      obtain ⟨α, hα, hxV⟩ := hexα
      exact ⟨x ⟨α, fun β ↦ b₂ β.val⟩, hxV, mem_iUnion₂.mpr ⟨α, hα, hx _⟩⟩
    exact Set.disjoint_left.mp
      (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hW12 hW₁o hW₂o)
      hcl1 (heq ▸ hcl2)
  have hcard_le : Cardinal.lift.{u} #(OmegaOne → Bool) ≤ #X :=
    (Cardinal.le_def _ _).mpr ⟨⟨fun b ↦ acc b.down, fun a b h ↦ by
      cases a; cases b; exact congrArg ULift.up (hacc_inj h)⟩⟩
  have hpow : #(OmegaOne → Bool) = 2 ^ 𝔠 := by
    rw [mk_arrow, mk_bool, OrdinalCardinalities.omegaOne, ← ch]
    simp only [lift_id]
  rw [hpow] at hcard_le
  have hcontra : (2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}) ≤ (𝔠 : Cardinal.{u}) := by
    have hl :
        Cardinal.lift.{u} ((2 : Cardinal.{0}) ^ 𝔠) = (2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}) := by
      simp
    exact (hl ▸ hcard_le).trans hX
  exact (cantor (𝔠 : Cardinal.{u})).not_ge hcontra

private abbrev CountableSub (α : Type) := {C : Set α // C.Countable}

private theorem mk_countableSub_le_aleph_one {α : Type} (hα : #α ≤ ℵ₁)
    (ch : continuum.{0} = aleph.{0} 1) : #(CountableSub α) ≤ ℵ₁ := by
  classical
  have hsur : ∀ C : CountableSub α, ∃ f : ℕ → Option α, C.val = {a | some a ∈ range f} := by
    intro C
    rcases C.val.eq_empty_or_nonempty with h | hne
    · refine ⟨fun _ ↦ none, ?_⟩
      ext a; simp [h]
    · obtain ⟨g, hg⟩ := C.property.exists_eq_range hne
      refine ⟨fun n ↦ some (g n), ?_⟩
      ext a; simp [hg]
  choose enc henc using hsur
  have hinj : Function.Injective enc := fun C₁ C₂ h ↦ Subtype.ext (by rw [henc C₁, henc C₂, h])
  have hopt : #(Option α) ≤ ℵ₁ := by
    rw [mk_option]
    exact (add_le_add hα le_rfl).trans (add_one_eq (aleph0_le_aleph 1)).le
  calc #(CountableSub α) ≤ #(ℕ → Option α) := mk_le_of_injective hinj
    _ = #(Option α) ^ (ℵ₀ : Cardinal.{0}) := by rw [mk_arrow, mk_nat]; simp
    _ ≤ ℵ₁ ^ (ℵ₀ : Cardinal.{0}) := power_le_power_right hopt
    _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [← ch, two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := by rw [← power_mul]
    _ = 2 ^ (ℵ₀ : Cardinal.{0}) := by rw [aleph0_mul_aleph0]
    _ = ℵ₁ := by rw [two_power_aleph0, ch]

private abbrev IndIndex :=
  Σ (C : CountableSub OmegaOne) (F : CountableSub (C.val → Bool)), (F.val → Bool)

private theorem mk_indIndex_le_aleph_one (ch : continuum.{0} = aleph.{0} 1) :
    #IndIndex ≤ ℵ₁ := by
  have hC : #(CountableSub OmegaOne) ≤ ℵ₁ :=
    mk_countableSub_le_aleph_one (by rw [OrdinalCardinalities.omegaOne]) ch
  have hF (C : CountableSub OmegaOne) : #(CountableSub (C.val → Bool)) ≤ ℵ₁ := by
    apply mk_countableSub_le_aleph_one _ ch
    rw [mk_arrow, mk_bool]; simp only [lift_id]
    have hcnt : #C.val ≤ ℵ₀ := mk_le_aleph0_iff.mpr C.property.to_subtype
    calc (2 : Cardinal.{0}) ^ #C.val ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hcnt
      _ = ℵ₁ := by rw [two_power_aleph0, ch]
  have hphi (C : CountableSub OmegaOne) (F : CountableSub (C.val → Bool)) :
      #(F.val → Bool) ≤ ℵ₁ := by
    rw [mk_arrow, mk_bool]; simp only [lift_id]
    have hcnt : #F.val ≤ ℵ₀ := mk_le_aleph0_iff.mpr F.property.to_subtype
    calc (2 : Cardinal.{0}) ^ #F.val ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hcnt
      _ = ℵ₁ := by rw [two_power_aleph0, ch]
  rw [mk_sigma]
  refine (Cardinal.sum_le_sum _ (fun _ ↦ ℵ₁) fun C ↦ ?_).trans ?_
  · rw [mk_sigma]
    refine (Cardinal.sum_le_sum _ (fun _ ↦ ℵ₁) fun F ↦ hphi C F).trans ?_
    rw [Cardinal.sum_const]
    simp only [lift_id]
    exact mul_le_of_le (aleph0_le_aleph 1) (hF C) le_rfl
  · rw [Cardinal.sum_const]
    simp only [lift_id]
    exact mul_le_of_le (aleph0_le_aleph 1) hC le_rfl

private def indMem (g : OmegaOne → Bool) : Set IndIndex :=
  {s | ∃ h : (fun c : s.1.val ↦ g c.val) ∈ s.2.1.val, s.2.2 ⟨_, h⟩ = true}

private theorem exists_indIndex_match (G : Set (OmegaOne → Bool)) (hG : G.Countable)
    (ε : (OmegaOne → Bool) → Bool) :
    ∃ s : IndIndex, ∀ g ∈ G, s ∈ indMem g ↔ ε g = true := by
  classical
  let P := {p : G × G // p.1 ≠ p.2}
  have hPcnt : Countable P := by
    have : Countable G := hG.to_subtype
    infer_instance
  let sepCoord (p : P) : OmegaOne :=
    (Function.ne_iff.mp (Subtype.coe_ne_coe.mpr p.property)).choose
  have hsepCoord (p : P) : p.val.1.val (sepCoord p) ≠ p.val.2.val (sepCoord p) :=
    (Function.ne_iff.mp (Subtype.coe_ne_coe.mpr p.property)).choose_spec
  let C : CountableSub OmegaOne := ⟨range sepCoord, countable_range sepCoord⟩
  let res (g : OmegaOne → Bool) : C.val → Bool := fun c ↦ g c.val
  have hres_inj : InjOn res G := by
    intro g₁ hg₁ g₂ hg₂ heq
    by_contra hne
    let p : P := ⟨(⟨g₁, hg₁⟩, ⟨g₂, hg₂⟩), fun h ↦ hne (congrArg Subtype.val h)⟩
    have := congrFun heq ⟨sepCoord p, mem_range_self p⟩
    exact hsepCoord p this
  let F : CountableSub (C.val → Bool) := ⟨res '' G, hG.image res⟩
  let φ (f : F.val) : Bool := ε f.property.choose
  refine ⟨⟨C, F, φ⟩, fun g hg ↦ ?_⟩
  have hmem : res g ∈ F.val := ⟨g, hg, rfl⟩
  have hchoose : hmem.choose = g := hres_inj hmem.choose_spec.1 hg hmem.choose_spec.2
  simp only [indMem, mem_ofPred_eq]
  constructor
  · rintro ⟨h, htrue⟩
    have : φ ⟨res g, h⟩ = ε g := by change ε h.choose = ε g; rw [hchoose]
    exact this ▸ htrue
  · intro htrue
    refine ⟨hmem, ?_⟩
    change ε hmem.choose = true
    rwa [hchoose]

/-- Under CH, every Lindelöf extremally disconnected space of size at most `2 ^ 𝔠` satisfies the
countable chain condition. -/
theorem ccc_of_ch_lindelof_extremallyDisconnected_cardinality_2_to_c {X : Type u}
    [TopologicalSpace X] [LindelofSpace X] [ExtremallyDisconnected X]
    (ch : continuum.{0} = aleph.{0} 1) (hX : #X ≤ 2 ^ 𝔠) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S ho hd
  by_contra hunc
  have hS_ge : Cardinal.lift.{u} (ℵ₁ : Cardinal.{0}) ≤ #S := by
    have : ℵ₁ ≤ #S :=
      aleph_one_le_iff.mpr (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
    simpa using this
  have hIS : Cardinal.lift.{u} #IndIndex ≤ #S :=
    (Cardinal.lift_le.mpr (mk_indIndex_le_aleph_one ch)).trans hS_ge
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).mp hIS
  let U : IndIndex → Set X := fun s ↦ (emb (ULift.up s)).val
  have hUo : ∀ s, IsOpen (U s) := fun s ↦ (ho _ (emb (ULift.up s)).property).1
  have hUne : ∀ s, (U s).Nonempty := fun s ↦ (ho _ (emb (ULift.up s)).property).2
  have hUdisj : ∀ s₁ s₂, s₁ ≠ s₂ → Disjoint (U s₁) (U s₂) := fun s₁ s₂ hne ↦ by
    have hne' : U s₁ ≠ U s₂ := fun h ↦ hne (ULift.up.inj (emb.injective (Subtype.ext h)))
    exact hd (emb (ULift.up s₁)).property (emb (ULift.up s₂)).property hne'
  choose x hx using hUne
  let I := OmegaOne → Bool
  let B (ε : I → Bool) (g : I) : Set IndIndex := if ε g = true then indMem g else (indMem g)ᶜ
  let W (ε : I → Bool) (g : I) : Set X := ⋃ s ∈ B ε g, U s
  have hWo (ε : I → Bool) (g : I) : IsOpen (W ε g) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hUo _
  have hne_inter : ∀ ε : I → Bool, (⋂ g : I, closure (W ε g)).Nonempty := fun ε ↦ by
    by_contra hempty
    have hcov : (Set.univ : Set X) ⊆ ⋃ g : I, (closure (W ε g))ᶜ := by
      intro z _
      by_contra hnot
      exact hempty ⟨z, mem_iInter.mpr fun g ↦ by_contra fun hn ↦ hnot (mem_iUnion.mpr ⟨g, hn⟩)⟩
    obtain ⟨G, hGcnt, hGcov⟩ := isLindelof_univ.elim_countable_subcover
      (fun g ↦ (closure (W ε g))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨s, hs⟩ := exists_indIndex_match G hGcnt ε
    obtain ⟨g, hgG, hzg⟩ := mem_iUnion₂.mp (hGcov (mem_univ (x s)))
    have hsB : s ∈ B ε g := by
      dsimp only [B]
      split_ifs with h
      · exact (hs g hgG).mpr h
      · exact fun hm ↦ h ((hs g hgG).mp hm)
    exact hzg (subset_closure (mem_iUnion₂.mpr ⟨s, hsB, hx s⟩))
  choose pt hpt using hne_inter
  have hpt_inj : Function.Injective pt := fun ε₁ ε₂ heq ↦ by
    by_contra hne
    obtain ⟨g, hg⟩ := Function.ne_iff.mp hne
    have hBdisj : Disjoint (B ε₁ g) (B ε₂ g) := by
      dsimp only [B]
      cases h1 : ε₁ g <;> cases h2 : ε₂ g
      · exact absurd (h1.trans h2.symm) hg
      · exact disjoint_compl_left
      · exact disjoint_compl_right
      · exact absurd (h1.trans h2.symm) hg
    have hWdisj : Disjoint (W ε₁ g) (W ε₂ g) := by
      rw [Set.disjoint_left]
      intro z hz1 hz2
      obtain ⟨s₁, hs₁, hzs₁⟩ := mem_iUnion₂.mp hz1
      obtain ⟨s₂, hs₂, hzs₂⟩ := mem_iUnion₂.mp hz2
      have hne_s : s₁ ≠ s₂ := fun h ↦ Set.disjoint_left.mp hBdisj hs₁ (h ▸ hs₂)
      exact Set.disjoint_left.mp (hUdisj s₁ s₂ hne_s) hzs₁ hzs₂
    exact Set.disjoint_left.mp
      (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hWdisj (hWo ε₁ g) (hWo ε₂ g))
      (mem_iInter.mp (hpt ε₁) g) (heq ▸ mem_iInter.mp (hpt ε₂) g)
  have hcard_le : Cardinal.lift.{u} #(I → Bool) ≤ #X :=
    (Cardinal.le_def _ _).mpr ⟨⟨fun ε ↦ pt ε.down, fun a b h ↦ by
      cases a; cases b; exact congrArg ULift.up (hpt_inj h)⟩⟩
  have hpow : #(I → Bool) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
    have hI : #I = (2 : Cardinal.{0}) ^ 𝔠 := by
      rw [mk_arrow, mk_bool, OrdinalCardinalities.omegaOne, ← ch]
      simp only [lift_id]
    rw [mk_arrow, mk_bool, hI]
    simp only [lift_id]
  rw [hpow] at hcard_le
  have hcontra : (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u})) ≤ 2 ^ 𝔠 := by
    have hl : Cardinal.lift.{u} ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)) =
        (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u})) := by
      simp
    exact (hl ▸ hcard_le).trans hX
  exact (cantor ((2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}))).not_ge hcontra

end TopologyByExample
