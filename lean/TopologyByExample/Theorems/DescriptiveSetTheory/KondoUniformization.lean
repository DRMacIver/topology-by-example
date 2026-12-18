/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic.TypeStar

/-!
# Kondo's `Π¹₁`-Uniformization Theorem on Cantor Space

This file establishes basic closure properties of analytic and coanalytic sets in Polish spaces
and proves Kondo's uniformization theorem for coanalytic relations on Cantor space
`Cantor := ℕ → Bool`: every coanalytic relation `Q ⊆ Cantor × Cantor` admits a coanalytic
uniformization `Q' ⊆ Q` with the same domain.

The proof follows the Novikov–Kondo–Addison tree-rank minimization method:
1. Represent `Qᶜ` as the projection of a finitely determined tree `T x y ⊆ List ℕ`, so
   `(x, y) ∈ Q ↔ WellFounded (ChildRel (T x y))`.
2. Enumerate `List ℕ` via `listCode : List ℕ ≃ ℕ` with `listCode [] = 0`,
   `u <+: v → listCode u ≤ listCode v`, and `u.length ≤ listCode u`.
3. Define `treeRank` on well-founded trees and characterize `treeRank T₁ u ≤ treeRank T₂ v`
   (and `<`) analytically via order-preserving tree homomorphisms `List ℕ → List ℕ`.
4. Select for each `x` the unique `y` lexicographically minimizing
   `n ↦ (treeRank (T x y) (listDecode n), y n)`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter MeasureTheory TopologicalSpace

namespace TopologyByExample.DescriptiveSetTheory

/-- Cantor space `ℕ → Bool`. -/
abbrev Cantor : Type := ℕ → Bool

private theorem polishSpace_cantor : PolishSpace Cantor := by
  have : IsCompletelyMetrizableSpace Bool := inferInstance
  have : IsCompletelyMetrizableSpace Cantor := inferInstance
  have : SecondCountableTopology Cantor := inferInstance
  exact {}

private theorem polishSpace_cantor2 : PolishSpace (Cantor × Cantor) := by
  have := polishSpace_cantor
  have : IsCompletelyMetrizableSpace (Cantor × Cantor) := inferInstance
  have : SecondCountableTopology (Cantor × Cantor) := inferInstance
  exact {}

private theorem polishSpace_cantor3 : PolishSpace (Cantor × Cantor × Cantor) := by
  have := polishSpace_cantor
  have := polishSpace_cantor2
  have : IsCompletelyMetrizableSpace (Cantor × Cantor × Cantor) := inferInstance
  have : SecondCountableTopology (Cantor × Cantor × Cantor) := inferInstance
  exact {}

private theorem polishSpace_cantor3_baire : PolishSpace ((Cantor × Cantor × Cantor) × (ℕ → ℕ)) := by
  have := polishSpace_cantor3
  have : IsCompletelyMetrizableSpace (ℕ → ℕ) := inferInstance
  have : IsCompletelyMetrizableSpace ((Cantor × Cantor × Cantor) × (ℕ → ℕ)) := inferInstance
  have : SecondCountableTopology ((Cantor × Cantor × Cantor) × (ℕ → ℕ)) := inferInstance
  exact {}

/-! ### Closure properties of analytic and coanalytic sets -/

/-- Every universal set in a Polish space is analytic. -/
theorem analyticSet_univ {α : Type*} [TopologicalSpace α] [PolishSpace α] :
    AnalyticSet (Set.univ : Set α) := by
  simpa only using (isClosed_univ : IsClosed (Set.univ : Set α)).analyticSet

/-- Finite union of analytic sets is analytic. -/
theorem analyticSet_union {α : Type*} [TopologicalSpace α] {s t : Set α}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∪ t) := by
  have h : s ∪ t = ⋃ b : Bool, cond b s t := by
    ext x; simp only [mem_union, cond_eq_ite, mem_iUnion, Bool.exists_bool, Bool.false_eq_true,
        ↓reduceIte, or_comm]
  rw [h]
  exact AnalyticSet.iUnion fun b ↦ match b with | false => ht | true => hs

/-- Finite intersection of analytic sets in a Hausdorff space is analytic. -/
theorem analyticSet_inter {α : Type*} [TopologicalSpace α] [T2Space α] {s t : Set α}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∩ t) := by
  have h : s ∩ t = ⋂ b : Bool, cond b s t := by
    ext x; simp only [mem_inter_iff, cond_eq_ite, mem_iInter, Bool.forall_bool, Bool.false_eq_true,
        ↓reduceIte, and_comm]
  rw [h]
  exact AnalyticSet.iInter fun b ↦ match b with | false => ht | true => hs

/-- Product of two analytic sets is analytic. -/
theorem analyticSet_prod {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    {s : Set α} {t : Set β} (hs : AnalyticSet s) (ht : AnalyticSet t) :
    AnalyticSet (s ×ˢ t) := by
  rcases analyticSet_iff_exists_polishSpace_range.mp hs with ⟨γ₁, t₁, p₁, f₁, hf₁, r₁⟩
  rcases analyticSet_iff_exists_polishSpace_range.mp ht with ⟨γ₂, t₂, p₂, f₂, hf₂, r₂⟩
  have hrange : range (Prod.map f₁ f₂) = s ×ˢ t := by
    rw [range_prodMap, r₁, r₂]
  rw [← hrange]
  exact @analyticSet_range_of_polishSpace _ _ (γ₁ × γ₂) inferInstance inferInstance
    (Prod.map f₁ f₂) (hf₁.prodMap hf₂)

/-- Preimage of an analytic set under a Borel measurable map between Polish spaces is analytic. -/
theorem analyticSet_preimage_of_measurable {α β : Type*}
    [TopologicalSpace α] [PolishSpace α] [MeasurableSpace α] [BorelSpace α]
    [TopologicalSpace β] [PolishSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : α → β} (hf : Measurable f) {s : Set β} (hs : AnalyticSet s) :
    AnalyticSet (f ⁻¹' s) := by
  have hgraph : MeasurableSet {p : α × β | f p.1 = p.2} :=
    measurableSet_eq_fun (hf.comp measurable_fst) measurable_snd
  have hA : AnalyticSet ({p : α × β | f p.1 = p.2} ∩ (Set.univ ×ˢ s)) :=
    analyticSet_inter hgraph.analyticSet (analyticSet_prod analyticSet_univ hs)
  have heq : Prod.fst '' ({p : α × β | f p.1 = p.2} ∩ (Set.univ ×ˢ s)) = f ⁻¹' s := by
    ext x
    simp only [mem_image, mem_inter_iff, mem_ofPred_eq, mem_prod, mem_univ, true_and,
      mem_preimage, Prod.exists]
    exact ⟨fun ⟨a, b, ⟨hab, hb⟩, hax⟩ ↦ by subst hax; subst hab; exact hb,
      fun hx ↦ ⟨x, f x, ⟨rfl, hx⟩, rfl⟩⟩
  rw [← heq]
  exact hA.image_of_continuous continuous_fst

/-- Preimage of an analytic set under a continuous map between Polish spaces is analytic. -/
theorem analyticSet_preimage_of_continuous {α β : Type*}
    [TopologicalSpace α] [PolishSpace α] [TopologicalSpace β] [PolishSpace β]
    {f : α → β} (hf : Continuous f) {s : Set β} (hs : AnalyticSet s) :
    AnalyticSet (f ⁻¹' s) := by
  let _ : MeasurableSpace α := borel α
  have _ : BorelSpace α := ⟨rfl⟩
  let _ : MeasurableSpace β := borel β
  have _ : BorelSpace β := ⟨rfl⟩
  exact analyticSet_preimage_of_measurable hf.measurable hs

/-- Every Borel set in a Polish space is coanalytic. -/
theorem coanalytic_of_measurableSet {α : Type*} [TopologicalSpace α] [PolishSpace α]
    [MeasurableSpace α] [BorelSpace α] {s : Set α} (hs : MeasurableSet s) :
    AnalyticSet sᶜ :=
  hs.compl.analyticSet

/-- Finite intersection of coanalytic sets is coanalytic. -/
theorem coanalytic_inter {α : Type*} [TopologicalSpace α] {s t : Set α}
    (hs : AnalyticSet sᶜ) (ht : AnalyticSet tᶜ) : AnalyticSet (s ∩ t)ᶜ := by
  rw [compl_inter]
  exact analyticSet_union hs ht

/-- Finite union of coanalytic sets in a Hausdorff space is coanalytic. -/
theorem coanalytic_union {α : Type*} [TopologicalSpace α] [T2Space α] {s t : Set α}
    (hs : AnalyticSet sᶜ) (ht : AnalyticSet tᶜ) : AnalyticSet (s ∪ t)ᶜ := by
  rw [compl_union]
  exact analyticSet_inter hs ht

/-- Countable intersection of coanalytic sets is coanalytic. -/
theorem coanalytic_iInter {α ι : Type*} [TopologicalSpace α] [Countable ι]
    {s : ι → Set α} (hs : ∀ i, AnalyticSet (s i)ᶜ) : AnalyticSet (⋂ i, s i)ᶜ := by
  rw [compl_iInter]
  exact AnalyticSet.iUnion hs

/-- Countable union of coanalytic sets in a Hausdorff space is coanalytic. -/
theorem coanalytic_iUnion {α ι : Type*} [TopologicalSpace α] [T2Space α]
    [Nonempty ι] [Countable ι] {s : ι → Set α} (hs : ∀ i, AnalyticSet (s i)ᶜ) :
    AnalyticSet (⋃ i, s i)ᶜ := by
  rw [compl_iUnion]
  exact AnalyticSet.iInter hs

/-- Preimage of a coanalytic set under a Borel measurable map between Polish spaces is
coanalytic. -/
theorem coanalytic_preimage_of_measurable {α β : Type*}
    [TopologicalSpace α] [PolishSpace α] [MeasurableSpace α] [BorelSpace α]
    [TopologicalSpace β] [PolishSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : α → β} (hf : Measurable f) {s : Set β} (hs : AnalyticSet sᶜ) :
    AnalyticSet (f ⁻¹' s)ᶜ := by
  rw [← preimage_compl]
  exact analyticSet_preimage_of_measurable hf hs

/-- Preimage of a coanalytic set under a continuous map between Polish spaces is coanalytic. -/
theorem coanalytic_preimage_of_continuous {α β : Type*}
    [TopologicalSpace α] [PolishSpace α] [TopologicalSpace β] [PolishSpace β]
    {f : α → β} (hf : Continuous f) {s : Set β} (hs : AnalyticSet sᶜ) :
    AnalyticSet (f ⁻¹' s)ᶜ := by
  rw [← preimage_compl]
  exact analyticSet_preimage_of_continuous hf hs

/-! ### Prefix-monotone bijection `List ℕ ≃ ℕ` -/

/-- Monotonicity of `Nat.pair` in its second argument. -/
private theorem nat_pair_strictMono_right (a : ℕ) : StrictMono (Nat.pair a) := by
  intro y₁ y₂ h
  simp only [Nat.pair]
  split_ifs with h1 h2 h2
  · exact Nat.add_lt_add_right (Nat.mul_lt_mul'' h h) a
  · omega
  · have h3 : a * a + a + y₁ ≤ a * a + a + a := Nat.add_le_add_left (Nat.le_of_not_lt h1) _
    have h4 : a + 1 ≤ y₂ := h2
    have h5 : a * a + a + a < (a + 1) * (a + 1) := by nlinarith
    have h6 : (a + 1) * (a + 1) ≤ y₂ * y₂ := Nat.mul_le_mul h4 h4
    omega
  · exact Nat.add_lt_add_left h _

/-- Encode `List ℕ` into `ℕ` with `[] ↦ 0` and strict prefix monotonicity. -/
def listCode : List ℕ → ℕ
  | [] => 0
  | a :: l => Nat.pair a (listCode l) + 1

/-- Decode `ℕ` back to `List ℕ`. -/
def listDecode : ℕ → List ℕ
  | 0 => []
  | n + 1 =>
    have : (Nat.unpair n).2 < n + 1 := Nat.lt_succ_of_le (Nat.unpair_right_le n)
    (Nat.unpair n).1 :: listDecode (Nat.unpair n).2

/-- `listDecode` is a left inverse to `listCode`. -/
theorem listDecode_listCode (l : List ℕ) : listDecode (listCode l) = l := by
  induction l with
  | nil => simp only [listCode, listDecode]
  | cons a l ih =>
    simp only [listCode, listDecode, Nat.unpair_pair, ih]

/-- `listCode` is a left inverse to `listDecode`. -/
theorem listCode_listDecode (n : ℕ) : listCode (listDecode n) = n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [listCode, listDecode]
    | succ m =>
      have hlt : (Nat.unpair m).2 < m + 1 := Nat.lt_succ_of_le (Nat.unpair_right_le m)
      simp [listDecode, listCode, ih _ hlt, Nat.pair_unpair]

/-- Bijection `List ℕ ≃ ℕ` with `[] ↦ 0` and prefix monotonicity. -/
def listNatEquiv : List ℕ ≃ ℕ where
  toFun := listCode
  invFun := listDecode
  left_inv := listDecode_listCode
  right_inv := listCode_listDecode

/-- Appending an element strictly increases `listCode`. -/
theorem listCode_lt_append_singleton (u : List ℕ) (k : ℕ) :
    listCode u < listCode (u ++ [k]) := by
  induction u with
  | nil => simp only [listCode, List.nil_append, lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le]
  | cons a l ih =>
    simp only [List.cons_append, listCode]
    exact Nat.add_lt_add_right (nat_pair_strictMono_right a ih) 1

/-- Prefix preserves order under `listCode`. -/
theorem listCode_le_of_prefix {u v : List ℕ} (h : u <+: v) :
    listCode u ≤ listCode v := by
  obtain ⟨t, rfl⟩ := h
  induction t using List.reverseRecOn with
  | nil => simp only [List.append_nil, Std.le_refl]
  | append_singleton t k ih =>
    rw [← List.append_assoc]
    exact ih.trans (listCode_lt_append_singleton (u ++ t) k).le

/-- Length of a list is bounded by its code. -/
theorem length_le_listCode (u : List ℕ) : u.length ≤ listCode u := by
  induction u with
  | nil => simp only [List.length_nil, listCode, Std.le_refl]
  | cons a l ih =>
    simp only [List.length_cons, listCode]
    have hy : listCode l ≤ Nat.pair a (listCode l) := Nat.right_le_pair a (listCode l)
    omega

/-! ### Tree representation of analytic sets in `Cantor × Cantor` -/

/-- A tree predicate on `Cantor × Cantor × List ℕ` representing an analytic subset
`A ⊆ Cantor × Cantor`. -/
structure AnalyticTree (A : Set (Cantor × Cantor)) where
  /-- Membership of a node `u : List ℕ` in the fiber tree over `(x, y)`. -/
  mem : Cantor → Cantor → List ℕ → Prop
  /-- Every fiber tree is prefix-closed. -/
  prefix_closed : ∀ x y {u v}, u <+: v → mem x y v → mem x y u
  /-- Membership of `u` depends only on the first `u.length` bits of `x` and `y`. -/
  prefix_det : ∀ {x x' y y' u},
    (∀ i < u.length, x i = x' i ∧ y i = y' i) → (mem x y u ↔ mem x' y' u)
  /-- Projection equals `A`. -/
  mem_iff : ∀ x y, (x, y) ∈ A ↔ ∃ g : ℕ → ℕ, ∀ n : ℕ, mem x y (List.ofFn fun i : Fin n ↦ g i)

/-- Every analytic subset of `Cantor × Cantor` is represented by an `AnalyticTree`. -/
theorem exists_analyticTree {A : Set (Cantor × Cantor)} (hA : AnalyticSet A) :
    Nonempty (AnalyticTree A) := by
  rcases analyticSet_iff_exists_polishSpace_range.mp hA with ⟨β, tβ, pβ, f₀, hf₀, hrange₀⟩
  by_cases hne : Nonempty β
  · obtain ⟨g₀, hg₀, hsurj⟩ := @PolishSpace.exists_nat_nat_continuous_surjective β tβ pβ hne
    let f : (ℕ → ℕ) → Cantor × Cantor := f₀ ∘ g₀
    have hf : Continuous f := hf₀.comp hg₀
    have hrange : range f = A := by rw [range_comp, hsurj.range_eq, image_univ, hrange₀]
    refine ⟨⟨fun x y u ↦ ∃ g : ℕ → ℕ,
          (∀ i : Fin u.length, g i = u[i]) ∧
          (∀ i < u.length, (f g).1 i = x i ∧ (f g).2 i = y i),
        ?_, ?_, ?_⟩⟩
    · rintro x y u v ⟨t, rfl⟩ ⟨g, hg1, hg2⟩
      refine ⟨g, fun i ↦ ?_, fun i hi ↦ hg2 i (Nat.lt_of_lt_of_le hi (by simp))⟩
      have hi' : (i : ℕ) < (u ++ t).length := Nat.lt_of_lt_of_le i.isLt (by simp)
      have h1 := hg1 ⟨i, hi'⟩
      simpa only [Fin.getElem_fin, List.getElem_append_left i.isLt] using h1
    · intro x x' y y' u hdet
      constructor <;> rintro ⟨g, hg1, hg2⟩ <;> refine ⟨g, hg1, fun i hi ↦ ?_⟩
      · exact ⟨(hg2 i hi).1.trans (hdet i hi).1, (hg2 i hi).2.trans (hdet i hi).2⟩
      · exact ⟨(hg2 i hi).1.trans (hdet i hi).1.symm, (hg2 i hi).2.trans (hdet i hi).2.symm⟩
    · intro x y
      constructor
      · intro hxy
        rw [← hrange] at hxy
        obtain ⟨g, hfg⟩ := hxy
        refine ⟨g, fun n ↦ ⟨g, fun i ↦ by simp, fun i _ ↦ ?_⟩⟩
        rw [hfg]
        exact ⟨rfl, rfl⟩
      · rintro ⟨g, hg⟩
        have hstep : ∀ n : ℕ, ∃ gn : ℕ → ℕ,
            (∀ i < n, gn i = g i) ∧ (∀ i < n, (f gn).1 i = x i ∧ (f gn).2 i = y i) := by
          intro n
          obtain ⟨gn, h1, h2⟩ := hg n
          refine ⟨gn, fun i hi ↦ ?_, fun i hi ↦ h2 i (by simpa using hi)⟩
          have h1' := h1 ⟨i, by simpa using hi⟩
          simpa only [Fin.getElem_fin, List.getElem_ofFn] using h1'
        choose gn hgn1 hgn2 using hstep
        have hlim_g : Tendsto gn atTop (𝓝 g) := by
          rw [tendsto_pi_nhds]
          intro i
          exact tendsto_atTop_of_eventually_const (i₀ := i + 1) fun n hn ↦ hgn1 n i (by omega)
        have hlim1 : Tendsto (fun n ↦ f (gn n)) atTop (𝓝 (f g)) :=
          hf.continuousAt.tendsto.comp hlim_g
        have hlim2 : Tendsto (fun n ↦ f (gn n)) atTop (𝓝 (x, y)) := by
          rw [nhds_prod_eq, Filter.tendsto_prod_iff']
          refine ⟨?_, ?_⟩
          · rw [tendsto_pi_nhds]
            intro i
            exact tendsto_atTop_of_eventually_const (i₀ := i + 1) fun n hn ↦
              (hgn2 n i (by omega)).1
          · rw [tendsto_pi_nhds]
            intro i
            exact tendsto_atTop_of_eventually_const (i₀ := i + 1) fun n hn ↦
              (hgn2 n i (by omega)).2
        have heq : f g = (x, y) := tendsto_nhds_unique hlim1 hlim2
        rw [← hrange]
        exact ⟨g, heq⟩
  · have hAempty : A = ∅ := by
      rw [← hrange₀]
      exact range_eq_empty_iff.mpr (not_nonempty_iff.mp hne)
    subst hAempty
    refine ⟨⟨fun _ _ _ ↦ False, fun _ _ _ _ _ h ↦ h, fun _ ↦ Iff.rfl, fun _ _ ↦ ?_⟩⟩
    simp only [mem_empty_iff_false, false_iff, not_exists]
    intro g hg
    exact hg 0

/-! ### Well-founded trees, tree rank, and analytic rank comparison -/

/-- Immediate-child relation on a tree `P : List ℕ → Prop` (child `<` parent). -/
def ChildRel (P : List ℕ → Prop) (v u : List ℕ) : Prop :=
  P v ∧ ∃ k : ℕ, v = u ++ [k]

private theorem ofFn_succ_eq_append (g : ℕ → ℕ) (n : ℕ) :
    (List.ofFn fun i : Fin (n + 1) ↦ g i) = (List.ofFn fun i : Fin n ↦ g i) ++ [g n] := by
  rw [List.ofFn_succ', List.concat_eq_append]
  rfl

/-- A prefix-closed tree `P` is well-founded iff it has no infinite branch. -/
theorem wellFounded_childRel_iff {P : List ℕ → Prop}
    (hP : ∀ {u v}, u <+: v → P v → P u) :
    WellFounded (ChildRel P) ↔ ¬ ∃ g : ℕ → ℕ, ∀ n : ℕ, P (List.ofFn fun i : Fin n ↦ g i) := by
  constructor
  · rintro hWF ⟨g, hg⟩
    let chain : ℕ → List ℕ := fun n ↦ List.ofFn fun i : Fin n ↦ g i
    let S : Set (List ℕ) := range chain
    have hne : S.Nonempty := ⟨chain 0, 0, rfl⟩
    have hmem : hWF.min S hne ∈ S := hWF.min_mem S hne
    obtain ⟨n, hn⟩ := hmem
    have hlt : ChildRel P (chain (n + 1)) (hWF.min S hne) := by
      rw [← hn]
      exact ⟨hg (n + 1), g n, ofFn_succ_eq_append g n⟩
    exact hWF.not_lt_min S (⟨n + 1, rfl⟩ : chain (n + 1) ∈ S) hlt
  · intro hno
    by_contra hnotwf
    have hex : ∃ u : List ℕ, ¬ Acc (ChildRel P) u := by
      by_contra hall
      push Not at hall
      exact hnotwf ⟨hall⟩
    obtain ⟨u₀, hu₀⟩ := hex
    have hstep : ∀ u : List ℕ, ¬ Acc (ChildRel P) u →
        ∃ k : ℕ, P (u ++ [k]) ∧ ¬ Acc (ChildRel P) (u ++ [k]) := by
      intro u hu
      by_contra hnone
      push Not at hnone
      refine hu (Acc.intro u fun v hv ↦ ?_)
      rcases hv with ⟨hpv, k, rfl⟩
      exact hnone k hpv
    let next : {u : List ℕ // ¬ Acc (ChildRel P) u} →
        {u : List ℕ // ¬ Acc (ChildRel P) u} := fun s ↦
      ⟨s.val ++ [(hstep s.val s.property).choose], (hstep s.val s.property).choose_spec.2⟩
    let seq : ℕ → {u : List ℕ // ¬ Acc (ChildRel P) u} := fun n ↦ next^[n] ⟨u₀, hu₀⟩
    have hseq_P : ∀ n : ℕ, P (seq (n + 1)).val := by
      intro n
      have hdef : seq (n + 1) = next (seq n) := Function.iterate_succ_apply' next n _
      rw [hdef]
      exact (hstep (seq n).val (seq n).property).choose_spec.1
    have hseq_len : ∀ n : ℕ, (seq n).val.length = u₀.length + n := by
      intro n
      induction n with
      | zero => simp [seq]
      | succ n ih =>
        have hdef : seq (n + 1) = next (seq n) := Function.iterate_succ_apply' next n _
        rw [hdef]
        simp [next, ih, Nat.add_assoc]
    have hseq_prefix : ∀ {m n : ℕ}, m ≤ n → (seq m).val <+: (seq n).val := by
      intro m n hmn
      induction hmn with
      | refl => exact List.prefix_rfl
      | @step k _ ih =>
        have hdef : seq (k + 1) = next (seq k) := Function.iterate_succ_apply' next k _
        rw [hdef]
        exact ih.trans ⟨[(hstep (seq k).val (seq k).property).choose], rfl⟩
    let g : ℕ → ℕ := fun i ↦
      if hi : i < (seq (i + 1)).val.length then (seq (i + 1)).val[i] else 0
    refine hno ⟨g, fun n ↦ ?_⟩
    have hpref : (List.ofFn fun i : Fin n ↦ g i) <+: (seq (n + 1)).val := by
      have hle : n ≤ (seq (n + 1)).val.length := by rw [hseq_len]; omega
      rw [List.prefix_iff_eq_take]
      refine List.ext_getElem (by simp [hle]) fun i hi1 hi2 ↦ ?_
      simp only [List.getElem_ofFn, List.getElem_take]
      have hi_lt_n : i < n := by simpa only [List.length_ofFn] using hi1
      have hi_len : i < (seq (i + 1)).val.length := by rw [hseq_len]; omega
      obtain ⟨t, ht⟩ := hseq_prefix (show i + 1 ≤ n + 1 by omega)
      simp only [g, hi_len, dite_true]
      simp only [← ht, List.getElem_append_left hi_len]
    exact hP hpref (hseq_P n)

/-- Ordinal rank of a node `u` in a well-founded tree `P`: `0` outside `P`, and
`max 1 (⨆ child, rank child + 1)` inside `P`. -/
def treeRank (P : List ℕ → Prop) (hWF : WellFounded (ChildRel P)) : List ℕ → Ordinal.{0} :=
  hWF.fix fun u rec ↦
    open Classical in
    if P u then
      max 1 (⨆ v : {v // ChildRel P v u}, rec v.val v.property + 1)
    else 0

theorem treeRank_eq_zero_of_not_mem {P : List ℕ → Prop} (hWF : WellFounded (ChildRel P))
    {u : List ℕ} (hu : ¬ P u) : treeRank P hWF u = 0 := by
  classical
  rw [treeRank, WellFounded.fix_eq]
  simp only [hu, ↓reduceIte]

theorem treeRank_eq_of_mem {P : List ℕ → Prop} (hWF : WellFounded (ChildRel P))
    {u : List ℕ} (hu : P u) :
    treeRank P hWF u = max 1 (⨆ v : {v // ChildRel P v u}, treeRank P hWF v.val + 1) := by
  classical
  rw [treeRank, WellFounded.fix_eq]
  simp only [hu, ↓reduceIte]

theorem one_le_treeRank_of_mem {P : List ℕ → Prop} (hWF : WellFounded (ChildRel P))
    {u : List ℕ} (hu : P u) : (1 : Ordinal.{0}) ≤ treeRank P hWF u := by
  rw [treeRank_eq_of_mem hWF hu]
  exact le_max_left _ _

private theorem bddAbove_ordinal_range {ι : Type} (f : ι → Ordinal.{0}) :
    BddAbove (range f) :=
  Ordinal.bddAbove_iff_small.mpr (small_range f)

theorem treeRank_child_lt {P : List ℕ → Prop} (hWF : WellFounded (ChildRel P))
    {u v : List ℕ} (hu : P u) (hv : ChildRel P v u) :
    treeRank P hWF v < treeRank P hWF u := by
  rw [treeRank_eq_of_mem hWF hu]
  refine lt_of_lt_of_le (Order.lt_succ (treeRank P hWF v)) ?_
  refine le_trans ?_ (le_max_right _ _)
  exact le_ciSup (bddAbove_ordinal_range _) (⟨v, hv⟩ : {w // ChildRel P w u})

theorem treeRank_lt_iff {P₁ P₂ : List ℕ → Prop}
    (h₁ : WellFounded (ChildRel P₁)) (h₂ : WellFounded (ChildRel P₂))
    (u v : List ℕ) :
    treeRank P₁ h₁ u < treeRank P₂ h₂ v ↔
      P₂ v ∧ (¬ P₁ u ∨ ∃ k : ℕ, P₂ (v ++ [k]) ∧ treeRank P₁ h₁ u ≤ treeRank P₂ h₂ (v ++ [k])) := by
  by_cases hv : P₂ v
  · by_cases hu : P₁ u
    · simp only [hv, hu, not_true_eq_false, false_or, true_and]
      rw [treeRank_eq_of_mem h₂ hv]
      have h1 : (1 : Ordinal.{0}) ≤ treeRank P₁ h₁ u := one_le_treeRank_of_mem h₁ hu
      rw [lt_max_iff]
      simp only [not_lt_of_ge h1, false_or]
      by_cases hne : Nonempty {w // ChildRel P₂ w v}
      · rw [lt_ciSup_iff (bddAbove_ordinal_range _)]
        constructor
        · rintro ⟨⟨w, hpw, k, rfl⟩, hlt⟩
          exact ⟨k, hpw, Order.lt_succ_iff.mp hlt⟩
        · rintro ⟨k, hpk, hle⟩
          exact ⟨⟨v ++ [k], hpk, k, rfl⟩, Order.lt_succ_iff.mpr hle⟩
      · have : IsEmpty {w // ChildRel P₂ w v} := not_nonempty_iff.mp hne
        have hsup : (⨆ w : {w // ChildRel P₂ w v}, treeRank P₂ h₂ w.val + 1) = 0 := by
          simp only [iSup_of_empty', csSup_empty, bot_eq_zero']
        rw [hsup]
        constructor
        · intro hlt; exact absurd hlt (not_lt_of_ge bot_le)
        · rintro ⟨k, hpk, _⟩
          exact (IsEmpty.false (⟨v ++ [k], hpk, k, rfl⟩ : {w // ChildRel P₂ w v})).elim
    · simp only [hv, hu, not_false_eq_true, true_or, and_self, iff_true]
      rw [treeRank_eq_zero_of_not_mem h₁ hu]
      exact lt_of_lt_of_le (by norm_num) (one_le_treeRank_of_mem h₂ hv)
  · simp only [hv, false_and, iff_false, not_lt]
    rw [treeRank_eq_zero_of_not_mem h₂ hv]
    exact bot_le

/-- Order-preserving tree homomorphism from `P₁` below `u` into `P₂` below `v`. -/
def TreeHom (P₁ P₂ : List ℕ → Prop) (u v : List ℕ) (f : List ℕ → List ℕ) : Prop :=
  (P₁ u → P₂ v) ∧ f u = v ∧
  ∀ s k, u <+: s → P₁ (s ++ [k]) → ∃ k', f (s ++ [k]) = f s ++ [k'] ∧ P₂ (f (s ++ [k]))

/-- A tree homomorphism preserves well-foundedness when mapped from the root `[]`. -/
theorem wellFounded_of_treeHom_nil {P₁ P₂ : List ℕ → Prop}
    (hP₁ : ∀ {u v}, u <+: v → P₁ v → P₁ u)
    {v : List ℕ} {f : List ℕ → List ℕ}
    (hf : TreeHom P₁ P₂ [] v f) (h₂ : WellFounded (ChildRel P₂)) :
    WellFounded (ChildRel P₁) := by
  rw [wellFounded_childRel_iff hP₁]
  rintro ⟨g, hg⟩
  let chain : ℕ → List ℕ := fun n ↦ f (List.ofFn fun i : Fin n ↦ g i)
  let S : Set (List ℕ) := range chain
  have hne : S.Nonempty := ⟨chain 0, 0, rfl⟩
  have hmem : h₂.min S hne ∈ S := h₂.min_mem S hne
  obtain ⟨n, hn⟩ := hmem
  have hsucc := ofFn_succ_eq_append g n
  have hmem1 : P₁ ((List.ofFn fun i : Fin n ↦ g i) ++ [g n]) := hsucc ▸ hg (n + 1)
  obtain ⟨k', hfeq, hpmem⟩ := hf.2.2 (List.ofFn fun i : Fin n ↦ g i) (g n) List.nil_prefix hmem1
  have hchain : chain (n + 1) = f ((List.ofFn fun i : Fin n ↦ g i) ++ [g n]) := by
    simp only [chain, hsucc]
  have hlt : ChildRel P₂ (chain (n + 1)) (h₂.min S hne) := by
    rw [← hn, hchain]
    exact ⟨hpmem, k', hfeq⟩
  exact h₂.not_lt_min S (⟨n + 1, rfl⟩ : chain (n + 1) ∈ S) hlt

/-- Existence of a `TreeHom` implies `treeRank` inequality. -/
theorem treeRank_le_of_treeHom {P₁ P₂ : List ℕ → Prop}
    (h₁ : WellFounded (ChildRel P₁)) (h₂ : WellFounded (ChildRel P₂))
    {u v : List ℕ} {f : List ℕ → List ℕ} (hf : TreeHom P₁ P₂ u v f) :
    treeRank P₁ h₁ u ≤ treeRank P₂ h₂ v := by
  induction u using h₁.induction generalizing v with
  | h u ih =>
    by_cases hu : P₁ u
    · have hv : P₂ v := hf.1 hu
      rw [treeRank_eq_of_mem h₁ hu]
      refine max_le (one_le_treeRank_of_mem h₂ hv) (ciSup_le' fun ⟨w, hpw, k, hw⟩ ↦ ?_)
      subst hw
      obtain ⟨k', hfeq, hpmem⟩ := hf.2.2 u k List.prefix_rfl hpw
      have hhom_w : TreeHom P₁ P₂ (u ++ [k]) (f (u ++ [k])) f := by
        refine ⟨fun _ ↦ hpmem, rfl, fun s k₁ hs hps ↦
          hf.2.2 s k₁ ((List.prefix_append u [k]).trans hs) hps⟩
      have hle : treeRank P₁ h₁ (u ++ [k]) ≤ treeRank P₂ h₂ (f (u ++ [k])) :=
        ih (u ++ [k]) ⟨hpw, k, rfl⟩ hhom_w
      have hchild : ChildRel P₂ (f (u ++ [k])) v := ⟨hpmem, k', by rw [hfeq, hf.2.1]⟩
      exact Order.succ_le_of_lt (lt_of_le_of_lt hle (treeRank_child_lt h₂ hv hchild))
    · rw [treeRank_eq_zero_of_not_mem h₁ hu]
      exact bot_le

/-- Recursive construction of a tree homomorphism from a rank inequality. -/
private def buildTreeHomRev {P₁ P₂ : List ℕ → Prop}
    (hP₁ : ∀ {a b}, a <+: b → P₁ b → P₁ a)
    (h₁ : WellFounded (ChildRel P₁)) (h₂ : WellFounded (ChildRel P₂))
    {u v : List ℕ} (hle : treeRank P₁ h₁ u ≤ treeRank P₂ h₂ v) :
    (r : List ℕ) →
      { w : List ℕ //
          P₁ (u ++ r.reverse) → P₂ w ∧ treeRank P₁ h₁ (u ++ r.reverse) ≤ treeRank P₂ h₂ w }
  | [] => ⟨v, fun hu ↦ by
      simp only [List.reverse_nil, List.append_nil] at hu ⊢
      have hv : P₂ v := by
        by_contra hnv
        rw [treeRank_eq_zero_of_not_mem h₂ hnv] at hle
        exact not_le_of_gt (lt_of_lt_of_le (by norm_num) (one_le_treeRank_of_mem h₁ hu)) hle
      exact ⟨hv, hle⟩⟩
  | k :: r =>
      let prev := buildTreeHomRev hP₁ h₁ h₂ hle r
      @dite _ (P₁ (u ++ (k :: r).reverse)) (Classical.propDecidable _)
        (fun h ↦
          have hmem : P₁ (u ++ r.reverse ++ [k]) := by
            simpa only [List.append_assoc, List.reverse_cons] using h
          have hprev_mem : P₁ (u ++ r.reverse) := hP₁ (List.prefix_append _ _) hmem
          have hprev := prev.property hprev_mem
          have hlt : treeRank P₁ h₁ (u ++ r.reverse ++ [k]) < treeRank P₂ h₂ prev.val :=
            lt_of_lt_of_le (treeRank_child_lt h₁ hprev_mem ⟨hmem, k, rfl⟩) hprev.2
          have hex : ∃ k' : ℕ, P₂ (prev.val ++ [k']) ∧
              treeRank P₁ h₁ (u ++ r.reverse ++ [k]) ≤ treeRank P₂ h₂ (prev.val ++ [k']) := by
            have hiff := (treeRank_lt_iff h₁ h₂ (u ++ r.reverse ++ [k]) prev.val).mp hlt
            exact hiff.2.resolve_left (not_not.mpr hmem)
          ⟨prev.val ++ [hex.choose], fun _ ↦ by
            simpa [List.reverse_cons, List.append_assoc] using hex.choose_spec⟩)
        (fun h ↦ ⟨prev.val ++ [0], fun h' ↦ absurd h' h⟩)

/-- `treeRank` inequality implies existence of a `TreeHom`. -/
theorem exists_treeHom_of_treeRank_le {P₁ P₂ : List ℕ → Prop}
    (hP₁ : ∀ {a b}, a <+: b → P₁ b → P₁ a)
    (h₁ : WellFounded (ChildRel P₁)) (h₂ : WellFounded (ChildRel P₂))
    {u v : List ℕ} (hle : treeRank P₁ h₁ u ≤ treeRank P₂ h₂ v) :
    ∃ f : List ℕ → List ℕ, TreeHom P₁ P₂ u v f := by
  classical
  let f : List ℕ → List ℕ := fun s ↦
    if u <+: s then (buildTreeHomRev hP₁ h₁ h₂ hle (s.drop u.length).reverse).val else []
  refine ⟨f, fun hu ↦ ?_, ?_, ?_⟩
  · by_contra hnv
    rw [treeRank_eq_zero_of_not_mem h₂ hnv] at hle
    exact not_le_of_gt (lt_of_lt_of_le (by norm_num) (one_le_treeRank_of_mem h₁ hu)) hle
  · have hdrop : u.drop u.length = [] := List.drop_length
    dsimp only [f]
    rw [ite_eq_left_iff.mpr (fun h ↦ absurd List.prefix_rfl h), hdrop]
    rfl
  · intro s k hs hmem
    have hsk : u <+: s ++ [k] := hs.trans (List.prefix_append s [k])
    have hdrop : (s ++ [k]).drop u.length = s.drop u.length ++ [k] := by
      obtain ⟨t, rfl⟩ := hs
      simp only [List.append_assoc, List.drop_left']
    have hrev : ((s ++ [k]).drop u.length).reverse = k :: (s.drop u.length).reverse := by
      rw [hdrop, List.reverse_append]
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append]
    have hu_eq : u ++ (k :: (s.drop u.length).reverse).reverse = s ++ [k] := by
      obtain ⟨t, rfl⟩ := hs
      simp only [List.drop_left', List.reverse_cons, List.reverse_reverse, List.append_assoc]
    have hmem' : P₁ (u ++ (k :: (s.drop u.length).reverse).reverse) := hu_eq.symm ▸ hmem
    have hfs : f s = (buildTreeHomRev hP₁ h₁ h₂ hle (s.drop u.length).reverse).val := by
      dsimp only [f]
      exact ite_eq_left_iff.mpr fun h ↦ absurd hs h
    have hfsk : f (s ++ [k]) =
        (buildTreeHomRev hP₁ h₁ h₂ hle (k :: (s.drop u.length).reverse)).val := by
      dsimp only [f]
      rw [ite_eq_left_iff.mpr fun h ↦ absurd hsk h, hrev]
    have hspec := (buildTreeHomRev hP₁ h₁ h₂ hle (k :: (s.drop u.length).reverse)).property hmem'
    rw [hfsk]
    unfold buildTreeHomRev at hspec ⊢
    simp only [hmem', dite_true] at hspec ⊢
    exact ⟨_, by rw [hfs], hspec.1⟩

/-- Decode a function `f : ℕ → ℕ` into `List ℕ → List ℕ` via `listNatEquiv`. -/
def decodeListFun (f : ℕ → ℕ) (s : List ℕ) : List ℕ :=
  listDecode (f (listCode s))

/-- Every function `List ℕ → List ℕ` is of the form `decodeListFun f`. -/
theorem exists_decodeListFun (g : List ℕ → List ℕ) :
    ∃ f : ℕ → ℕ, decodeListFun f = g :=
  ⟨fun n ↦ listCode (g (listDecode n)), funext fun s ↦ by
    simp [decodeListFun, listDecode_listCode]⟩

/-! ### Analyticity of tree-homomorphism comparison -/

private theorem isOpen_eq_const_discrete {α β : Type*} [TopologicalSpace α]
    [TopologicalSpace β] [DiscreteTopology β] {f : α → β} (hf : Continuous f) (c : β) :
    IsOpen {x : α | f x = c} :=
  (isOpen_discrete ({c} : Set β)).preimage hf

private theorem isOpen_eq_bool {α : Type*} [TopologicalSpace α] {f g : α → Bool}
    (hf : Continuous f) (hg : Continuous g) : IsOpen {x : α | f x = g x} := by
  have heq : {x : α | f x = g x} =
      ({x | f x = false} ∩ {x | g x = false}) ∪ ({x | f x = true} ∩ {x | g x = true}) := by
    ext x
    cases h1 : f x <;> cases h2 : g x <;> simp [h1, h2]
  rw [heq]
  exact ((isOpen_eq_const_discrete hf false).inter (isOpen_eq_const_discrete hg false)).union
    ((isOpen_eq_const_discrete hf true).inter (isOpen_eq_const_discrete hg true))

private theorem isOpen_analyticTree_mem {A : Set (Cantor × Cantor)} (AT : AnalyticTree A)
    (s : List ℕ) : IsOpen {p : Cantor × Cantor | AT.mem p.1 p.2 s} := by
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x, y⟩ hxy
  let U : Set (Cantor × Cantor) :=
    ⋂ i : Fin s.length, {p : Cantor × Cantor | p.1 i = x i ∧ p.2 i = y i}
  refine ⟨U, ?_, ?_, ?_⟩
  · rintro ⟨x', y'⟩ hmem
    have hdet : ∀ i < s.length, x i = x' i ∧ y i = y' i := by
      intro i hi
      have hi' := mem_iInter.mp hmem ⟨i, hi⟩
      exact ⟨hi'.1.symm, hi'.2.symm⟩
    exact (AT.prefix_det hdet).mp hxy
  · refine isOpen_iInter_of_finite fun i ↦ ?_
    have h1 : IsOpen {p : Cantor × Cantor | p.1 i = x i} :=
      isOpen_eq_const_discrete (f := fun p : Cantor × Cantor ↦ p.1 i)
        ((continuous_apply (i : ℕ)).comp continuous_fst) (x i)
    have h2 : IsOpen {p : Cantor × Cantor | p.2 i = y i} :=
      isOpen_eq_const_discrete (f := fun p : Cantor × Cantor ↦ p.2 i)
        ((continuous_apply (i : ℕ)).comp continuous_snd) (y i)
    exact h1.inter h2
  · simp only [mem_iInter, mem_ofPred_eq, and_self, implies_true, U]

private theorem measurableSet_analyticTree_mem {A : Set (Cantor × Cantor)} (AT : AnalyticTree A)
    (s : List ℕ) : MeasurableSet {p : Cantor × Cantor | AT.mem p.1 p.2 s} :=
  (isOpen_analyticTree_mem AT s).measurableSet

private theorem analyticSet_exists_treeHom {A : Set (Cantor × Cantor)} (AT : AnalyticTree A)
    (u v : List ℕ) (swap : Bool) :
    AnalyticSet {q : Cantor × Cantor × Cantor |
      ∃ f : ℕ → ℕ,
        TreeHom
          (if swap then AT.mem q.1 q.2.1 else AT.mem q.1 q.2.2)
          (if swap then AT.mem q.1 q.2.2 else AT.mem q.1 q.2.1)
          u v (decodeListFun f)} := by
  let Ω := (Cantor × Cantor × Cantor) × (ℕ → ℕ)
  have : PolishSpace Ω := polishSpace_cantor3_baire
  let m1 (s : List ℕ) : Set Ω :=
    {p : Ω | (if swap then AT.mem p.1.1 p.1.2.1 s else AT.mem p.1.1 p.1.2.2 s)}
  let m2 (s : List ℕ) : Set Ω :=
    {p : Ω | (if swap then AT.mem p.1.1 p.1.2.2 s else AT.mem p.1.1 p.1.2.1 s)}
  have hm1 : ∀ s, MeasurableSet (m1 s) := fun s ↦ by
    cases swap
    · exact (measurableSet_analyticTree_mem AT s).preimage
        ((continuous_fst.comp continuous_fst).prodMk
          (continuous_snd.comp (continuous_snd.comp continuous_fst))).measurable
    · exact (measurableSet_analyticTree_mem AT s).preimage
        ((continuous_fst.comp continuous_fst).prodMk
          (continuous_fst.comp (continuous_snd.comp continuous_fst))).measurable
  have hm2 : ∀ s, MeasurableSet (m2 s) := fun s ↦ by
    cases swap
    · exact (measurableSet_analyticTree_mem AT s).preimage
        ((continuous_fst.comp continuous_fst).prodMk
          (continuous_fst.comp (continuous_snd.comp continuous_fst))).measurable
    · exact (measurableSet_analyticTree_mem AT s).preimage
        ((continuous_fst.comp continuous_fst).prodMk
          (continuous_snd.comp (continuous_snd.comp continuous_fst))).measurable
  have hfn_eq : ∀ (a b : ℕ), MeasurableSet {p : Ω | p.2 a = b} := fun a b ↦
    (isOpen_eq_const_discrete (f := fun p : Ω ↦ p.2 a)
      ((continuous_apply a).comp continuous_snd) b).measurableSet
  have hdec_eq : ∀ (s t : List ℕ), MeasurableSet {p : Ω | decodeListFun p.2 s = t} := fun s t ↦ by
    have heq : {p : Ω | decodeListFun p.2 s = t} = {p : Ω | p.2 (listCode s) = listCode t} := by
      ext p
      simp only [mem_ofPred_eq, decodeListFun]
      exact ⟨fun h ↦ by rw [← h, listCode_listDecode], fun h ↦ by rw [h, listDecode_listCode]⟩
    rw [heq]
    exact hfn_eq (listCode s) (listCode t)
  have h1 : MeasurableSet {p : Ω |
      (if swap then AT.mem p.1.1 p.1.2.1 u else AT.mem p.1.1 p.1.2.2 u) →
      (if swap then AT.mem p.1.1 p.1.2.2 v else AT.mem p.1.1 p.1.2.1 v)} := by
    have heq : {p : Ω |
        (if swap then AT.mem p.1.1 p.1.2.1 u else AT.mem p.1.1 p.1.2.2 u) →
        (if swap then AT.mem p.1.1 p.1.2.2 v else AT.mem p.1.1 p.1.2.1 v)} =
        (m1 u)ᶜ ∪ m2 v := by
      ext p; simp only [imp_iff_not_or, mem_ofPred_eq, mem_union, mem_compl_iff, m1, m2]
    rw [heq]
    exact (hm1 u).compl.union (hm2 v)
  have h2 : MeasurableSet {p : Ω | decodeListFun p.2 u = v} := hdec_eq u v
  have h3 : MeasurableSet {p : Ω |
      ∀ (s : List ℕ) (k : ℕ), u <+: s →
        (if swap then AT.mem p.1.1 p.1.2.1 (s ++ [k]) else AT.mem p.1.1 p.1.2.2 (s ++ [k])) →
        ∃ k' : ℕ, decodeListFun p.2 (s ++ [k]) = decodeListFun p.2 s ++ [k'] ∧
          (if swap then AT.mem p.1.1 p.1.2.2 (decodeListFun p.2 (s ++ [k]))
            else AT.mem p.1.1 p.1.2.1 (decodeListFun p.2 (s ++ [k])))} := by
    have heq :
        {p : Ω |
          ∀ (s : List ℕ) (k : ℕ), u <+: s →
            (if swap then AT.mem p.1.1 p.1.2.1 (s ++ [k]) else AT.mem p.1.1 p.1.2.2 (s ++ [k])) →
            ∃ k' : ℕ, decodeListFun p.2 (s ++ [k]) = decodeListFun p.2 s ++ [k'] ∧
              (if swap then AT.mem p.1.1 p.1.2.2 (decodeListFun p.2 (s ++ [k]))
                else AT.mem p.1.1 p.1.2.1 (decodeListFun p.2 (s ++ [k])))} =
        ⋂ s : List ℕ, ⋂ k : ℕ, ⋂ _ : u <+: s,
          (m1 (s ++ [k]))ᶜ ∪
            ⋃ t : List ℕ, ⋃ k' : ℕ,
              ({p : Ω | decodeListFun p.2 s = t} ∩
               {p : Ω | decodeListFun p.2 (s ++ [k]) = t ++ [k']} ∩
               m2 (t ++ [k'])) := by
      ext p
      simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, mem_iUnion, mem_inter_iff,
        m1, m2]
      constructor
      · intro h s k hs
        by_cases hmem : (if swap then AT.mem p.1.1 p.1.2.1 (s ++ [k])
            else AT.mem p.1.1 p.1.2.2 (s ++ [k]))
        · right
          obtain ⟨k', hfeq, hm2p⟩ := h s k hs hmem
          exact ⟨decodeListFun p.2 s, k', ⟨rfl, hfeq⟩, hfeq ▸ hm2p⟩
        · exact Or.inl hmem
      · intro h s k hs hmem
        rcases h s k hs with hnot | ⟨t, k', ⟨ht, htk⟩, hm2p⟩
        · exact absurd hmem hnot
        · exact ⟨k', by rw [ht, htk], by rw [htk]; exact hm2p⟩
    rw [heq]
    refine MeasurableSet.iInter fun s ↦ MeasurableSet.iInter fun k ↦
      MeasurableSet.iInter fun _ ↦ (hm1 (s ++ [k])).compl.union ?_
    refine MeasurableSet.iUnion fun t ↦ MeasurableSet.iUnion fun k' ↦ ?_
    exact ((hdec_eq s t).inter (hdec_eq (s ++ [k]) (t ++ [k']))).inter (hm2 (t ++ [k']))
  have htotal : MeasurableSet {p : Ω |
      TreeHom
        (if swap then AT.mem p.1.1 p.1.2.1 else AT.mem p.1.1 p.1.2.2)
        (if swap then AT.mem p.1.1 p.1.2.2 else AT.mem p.1.1 p.1.2.1)
        u v (decodeListFun p.2)} := by
    have heq : {p : Ω |
        TreeHom
          (if swap then AT.mem p.1.1 p.1.2.1 else AT.mem p.1.1 p.1.2.2)
          (if swap then AT.mem p.1.1 p.1.2.2 else AT.mem p.1.1 p.1.2.1)
          u v (decodeListFun p.2)} =
        {p : Ω |
          (if swap then AT.mem p.1.1 p.1.2.1 u else AT.mem p.1.1 p.1.2.2 u) →
          (if swap then AT.mem p.1.1 p.1.2.2 v else AT.mem p.1.1 p.1.2.1 v)} ∩
        ({p : Ω | decodeListFun p.2 u = v} ∩
          {p : Ω |
            ∀ (s : List ℕ) (k : ℕ), u <+: s →
              (if swap then AT.mem p.1.1 p.1.2.1 (s ++ [k]) else AT.mem p.1.1 p.1.2.2 (s ++ [k])) →
              ∃ k' : ℕ, decodeListFun p.2 (s ++ [k]) = decodeListFun p.2 s ++ [k'] ∧
                (if swap then AT.mem p.1.1 p.1.2.2 (decodeListFun p.2 (s ++ [k]))
                  else AT.mem p.1.1 p.1.2.1 (decodeListFun p.2 (s ++ [k])))}) := by
      ext p; cases swap <;> simp [TreeHom]
    rw [heq]
    exact h1.inter (h2.inter h3)
  have himg : Prod.fst '' {p : Ω |
      TreeHom
        (if swap then AT.mem p.1.1 p.1.2.1 else AT.mem p.1.1 p.1.2.2)
        (if swap then AT.mem p.1.1 p.1.2.2 else AT.mem p.1.1 p.1.2.1)
        u v (decodeListFun p.2)} =
      {q : Cantor × Cantor × Cantor |
        ∃ f : ℕ → ℕ,
          TreeHom
            (if swap then AT.mem q.1 q.2.1 else AT.mem q.1 q.2.2)
            (if swap then AT.mem q.1 q.2.2 else AT.mem q.1 q.2.1)
            u v (decodeListFun f)} := by
    ext q
    simp only [mem_image, mem_ofPred_eq, Prod.exists, exists_and_right, exists_eq_right, Ω]
  rw [← himg]
  exact htotal.analyticSet.image_of_continuous continuous_fst

/-! ### Kondo's `Π¹₁`-Uniformization Theorem -/

/-- Auxiliary agreement predicate for the lexicographic rank minimization sequence. -/
private def KondoAgrees {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) (x : Cantor)
    (n : ℕ) (seq : (i : ℕ) → i < n → Ordinal.{0} × Bool) (y : Cantor) : Prop :=
  ∃ hWF : WellFounded (ChildRel (AT.mem x y)),
    ∀ (i : ℕ) (hi : i < n),
      treeRank (AT.mem x y) hWF (listDecode i) = (seq i hi).1 ∧ y i = (seq i hi).2

/-- One-step extension of the lexicographically minimal `(treeRank, bit)` sequence. -/
private def kondoMinStep {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) (x : Cantor) (m : ℕ)
    (prev : { seq : (i : ℕ) → i < m → Ordinal.{0} × Bool // ∃ y, KondoAgrees AT x m seq y }) :
    { seq : (i : ℕ) → i < m + 1 → Ordinal.{0} × Bool // ∃ y, KondoAgrees AT x (m + 1) seq y } :=
  let S_ord : Set Ordinal.{0} :=
    {α | ∃ (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y))),
      (∀ (i : ℕ) (hi : i < m),
        treeRank (AT.mem x y) hWF (listDecode i) = (prev.val i hi).1 ∧
        y i = (prev.val i hi).2) ∧
      treeRank (AT.mem x y) hWF (listDecode m) = α}
  have hS_ne : S_ord.Nonempty := by
    obtain ⟨y, hWF, hy⟩ := prev.property
    exact ⟨treeRank (AT.mem x y) hWF (listDecode m), y, hWF, hy, rfl⟩
  let αm : Ordinal.{0} := sInf S_ord
  have hαm_mem : αm ∈ S_ord := csInf_mem hS_ne
  let canFalse : Prop :=
    ∃ (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y))),
      (∀ (i : ℕ) (hi : i < m),
        treeRank (AT.mem x y) hWF (listDecode i) = (prev.val i hi).1 ∧
        y i = (prev.val i hi).2) ∧
      treeRank (AT.mem x y) hWF (listDecode m) = αm ∧ y m = false
  let bm : Bool := @ite _ canFalse (Classical.propDecidable _) false true
  have hex : ∃ (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y))),
      (∀ (i : ℕ) (hi : i < m),
        treeRank (AT.mem x y) hWF (listDecode i) = (prev.val i hi).1 ∧
        y i = (prev.val i hi).2) ∧
      treeRank (AT.mem x y) hWF (listDecode m) = αm ∧ y m = bm := by
    by_cases hf : canFalse
    · have hbm : bm = false := by simp only [Bool.ite_true_right, hf, decide_true, Bool.not_true,
        Bool.or_self, bm]
      rw [hbm]
      exact hf
    · have hbm : bm = true := by simp only [Bool.ite_true_right, hf, decide_false, Bool.not_false,
        Bool.or_false, bm]
      rw [hbm]
      obtain ⟨y, hWF, hy, hrk⟩ := hαm_mem
      have hyt : y m = true := by
        cases h : y m
        · exact absurd ⟨y, hWF, hy, hrk, h⟩ hf
        · rfl
      exact ⟨y, hWF, hy, hrk, hyt⟩
  ⟨fun i hi ↦ if him : i < m then prev.val i him else (αm, bm), by
    obtain ⟨y, hWF, hy, hrk, hbit⟩ := hex
    refine ⟨y, hWF, fun i hi ↦ ?_⟩
    by_cases him : i < m
    · simpa only [him, ↓reduceDIte] using hy i him
    · have hieq : i = m := by omega
      subst hieq
      simp [hrk, hbit]⟩

/-- Recursive construction of the lexicographically minimal `(treeRank, bit)` sequence. -/
private def kondoMinSeq {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) (x y₀ : Cantor)
    (hy₀ : WellFounded (ChildRel (AT.mem x y₀))) :
    (n : ℕ) → { seq : (i : ℕ) → i < n → Ordinal.{0} × Bool // ∃ y, KondoAgrees AT x n seq y }
  | 0 => ⟨fun _ hi ↦ absurd hi (Nat.not_lt_zero _),
      ⟨y₀, hy₀, fun _ hi ↦ absurd hi (Nat.not_lt_zero _)⟩⟩
  | m + 1 => kondoMinStep AT x m (kondoMinSeq AT x y₀ hy₀ m)

private theorem kondoMinSeq_eq {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) (x y₀ : Cantor)
    (hy₀ : WellFounded (ChildRel (AT.mem x y₀))) {m n : ℕ} (hmn : m ≤ n)
    (i : ℕ) (him : i < m) :
    (kondoMinSeq AT x y₀ hy₀ n).val i (lt_of_lt_of_le him hmn) =
      (kondoMinSeq AT x y₀ hy₀ m).val i him := by
  induction hmn with
  | refl => rfl
  | @step k hmk ih =>
    have hik : i < k := lt_of_lt_of_le him hmk
    have hstep :
        (kondoMinSeq AT x y₀ hy₀ (k + 1)).val i (lt_of_lt_of_le him (Nat.le_succ_of_le hmk)) =
        (kondoMinSeq AT x y₀ hy₀ k).val i hik := by
      simp only [kondoMinSeq, kondoMinStep, Bool.ite_true_right, Bool.or_false, hik, ↓reduceDIte]
    exact hstep.trans ih

private theorem kondoMinSeq_min_le {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) (x y₀ : Cantor)
    (hy₀ : WellFounded (ChildRel (AT.mem x y₀))) (n : ℕ)
    (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y)))
    (hy : ∀ i < n,
      treeRank (AT.mem x y) hWF (listDecode i) =
        ((kondoMinSeq AT x y₀ hy₀ (i + 1)).val i (Nat.lt_succ_self i)).1 ∧
      y i = ((kondoMinSeq AT x y₀ hy₀ (i + 1)).val i (Nat.lt_succ_self i)).2) :
    ((kondoMinSeq AT x y₀ hy₀ (n + 1)).val n (Nat.lt_succ_self n)).1 ≤
      treeRank (AT.mem x y) hWF (listDecode n) := by
  have hdef : ((kondoMinSeq AT x y₀ hy₀ (n + 1)).val n (Nat.lt_succ_self n)).1 =
      sInf {α : Ordinal.{0} |
        ∃ (y' : Cantor) (hWF' : WellFounded (ChildRel (AT.mem x y'))),
          (∀ (i : ℕ) (hi : i < n),
            treeRank (AT.mem x y') hWF' (listDecode i) =
              ((kondoMinSeq AT x y₀ hy₀ n).val i hi).1 ∧
            y' i = ((kondoMinSeq AT x y₀ hy₀ n).val i hi).2) ∧
          treeRank (AT.mem x y') hWF' (listDecode n) = α} := by
    simp only [kondoMinSeq, kondoMinStep, Bool.ite_true_right, Bool.or_false, lt_self_iff_false,
        ↓reduceDIte]
  rw [hdef]
  refine csInf_le' ⟨y, hWF, fun i hi ↦ ?_, rfl⟩
  have heq := kondoMinSeq_eq AT x y₀ hy₀ (Nat.succ_le_of_lt hi) i (Nat.lt_succ_self i)
  simpa only [heq, Nat.succ_eq_add_one] using hy i hi

private theorem kondoMinSeq_min_bit {A : Set (Cantor × Cantor)} (AT : AnalyticTree A)
    (x y₀ : Cantor) (hy₀ : WellFounded (ChildRel (AT.mem x y₀))) (n : ℕ)
    (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y)))
    (hy : ∀ i < n,
      treeRank (AT.mem x y) hWF (listDecode i) =
        ((kondoMinSeq AT x y₀ hy₀ (i + 1)).val i (Nat.lt_succ_self i)).1 ∧
      y i = ((kondoMinSeq AT x y₀ hy₀ (i + 1)).val i (Nat.lt_succ_self i)).2)
    (hrk : treeRank (AT.mem x y) hWF (listDecode n) =
      ((kondoMinSeq AT x y₀ hy₀ (n + 1)).val n (Nat.lt_succ_self n)).1)
    (hfalse : y n = false) :
    ((kondoMinSeq AT x y₀ hy₀ (n + 1)).val n (Nat.lt_succ_self n)).2 = false := by
  have hdef1 : ((kondoMinSeq AT x y₀ hy₀ (n + 1)).val n (Nat.lt_succ_self n)).1 =
      sInf {α : Ordinal.{0} |
        ∃ (y' : Cantor) (hWF' : WellFounded (ChildRel (AT.mem x y'))),
          (∀ (i : ℕ) (hi : i < n),
            treeRank (AT.mem x y') hWF' (listDecode i) =
              ((kondoMinSeq AT x y₀ hy₀ n).val i hi).1 ∧
            y' i = ((kondoMinSeq AT x y₀ hy₀ n).val i hi).2) ∧
          treeRank (AT.mem x y') hWF' (listDecode n) = α} := by
    simp only [kondoMinSeq, kondoMinStep, Bool.ite_true_right, Bool.or_false, lt_self_iff_false,
        ↓reduceDIte]
  have hcan : ∃ (y' : Cantor) (hWF' : WellFounded (ChildRel (AT.mem x y'))),
      (∀ (i : ℕ) (hi : i < n),
        treeRank (AT.mem x y') hWF' (listDecode i) =
          ((kondoMinSeq AT x y₀ hy₀ n).val i hi).1 ∧
        y' i = ((kondoMinSeq AT x y₀ hy₀ n).val i hi).2) ∧
      treeRank (AT.mem x y') hWF' (listDecode n) =
        sInf {α : Ordinal.{0} |
          ∃ (y'' : Cantor) (hWF'' : WellFounded (ChildRel (AT.mem x y''))),
            (∀ (i : ℕ) (hi : i < n),
              treeRank (AT.mem x y'') hWF'' (listDecode i) =
                ((kondoMinSeq AT x y₀ hy₀ n).val i hi).1 ∧
              y'' i = ((kondoMinSeq AT x y₀ hy₀ n).val i hi).2) ∧
            treeRank (AT.mem x y'') hWF'' (listDecode n) = α} ∧
      y' n = false := by
    refine ⟨y, hWF, fun i hi ↦ ?_, hrk.trans hdef1, hfalse⟩
    have heq := kondoMinSeq_eq AT x y₀ hy₀ (Nat.succ_le_of_lt hi) i (Nat.lt_succ_self i)
    simpa only [heq, Nat.succ_eq_add_one] using hy i hi
  simp only [kondoMinSeq, kondoMinStep, Nat.lt_irrefl, dite_false]
  simp only [hcan, ↓reduceIte]

/-- Analytic set of triples `(x, y, y')` where `y'` lexicographically dominates `y` in
tree-rank / bit order for `AT`. -/
private def kondoBetter {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) :
    Set (Cantor × Cantor × Cantor) :=
  let rkLe_y'_y (u v : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | ∃ f : ℕ → ℕ, TreeHom (AT.mem q.1 q.2.2) (AT.mem q.1 q.2.1) u v (decodeListFun f)}
  let rkLe_y_y' (u v : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | ∃ f : ℕ → ℕ, TreeHom (AT.mem q.1 q.2.1) (AT.mem q.1 q.2.2) u v (decodeListFun f)}
  let rkEq (u : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    rkLe_y'_y u u ∩ rkLe_y_y' u u
  let rkLt (u : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | AT.mem q.1 q.2.1 u} ∩
      ({q | ¬ AT.mem q.1 q.2.2 u} ∪
        ⋃ k : ℕ, ({q | AT.mem q.1 q.2.1 (u ++ [k])} ∩ rkLe_y'_y u (u ++ [k])))
  ⋃ n : ℕ,
    (⋂ i : Fin n, rkEq (listDecode i) ∩ {q | q.2.2 i = q.2.1 i}) ∩
      (rkLt (listDecode n) ∪
        (rkEq (listDecode n) ∩ {q | q.2.2 n = false ∧ q.2.1 n = true}))

private theorem kondoBetter_analytic {A : Set (Cantor × Cantor)} (AT : AnalyticTree A) :
    AnalyticSet (kondoBetter AT) := by
  have : PolishSpace (Cantor × Cantor × Cantor) := polishSpace_cantor3
  let rkLe_y'_y (u v : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | ∃ f : ℕ → ℕ, TreeHom (AT.mem q.1 q.2.2) (AT.mem q.1 q.2.1) u v (decodeListFun f)}
  let rkLe_y_y' (u v : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | ∃ f : ℕ → ℕ, TreeHom (AT.mem q.1 q.2.1) (AT.mem q.1 q.2.2) u v (decodeListFun f)}
  let rkEq (u : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    rkLe_y'_y u u ∩ rkLe_y_y' u u
  let rkLt (u : List ℕ) : Set (Cantor × Cantor × Cantor) :=
    {q | AT.mem q.1 q.2.1 u} ∩
      ({q | ¬ AT.mem q.1 q.2.2 u} ∪
        ⋃ k : ℕ, ({q | AT.mem q.1 q.2.1 (u ++ [k])} ∩ rkLe_y'_y u (u ++ [k])))
  have hrkLe_y'_y_an : ∀ u v, AnalyticSet (rkLe_y'_y u v) := fun u v ↦ by
    simpa only [Bool.false_eq_true, ↓reduceIte,
        rkLe_y'_y] using analyticSet_exists_treeHom AT u v false
  have hrkLe_y_y'_an : ∀ u v, AnalyticSet (rkLe_y_y' u v) := fun u v ↦ by
    simpa only [↓reduceIte, rkLe_y_y'] using analyticSet_exists_treeHom AT u v true
  have hrkEq_an : ∀ u, AnalyticSet (rkEq u) := fun u ↦
    analyticSet_inter (hrkLe_y'_y_an u u) (hrkLe_y_y'_an u u)
  have hmem_y : ∀ s, MeasurableSet {q : Cantor × Cantor × Cantor | AT.mem q.1 q.2.1 s} := fun s ↦
    (measurableSet_analyticTree_mem AT s).preimage
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd)).measurable
  have hmem_y' : ∀ s, MeasurableSet {q : Cantor × Cantor × Cantor | AT.mem q.1 q.2.2 s} := fun s ↦
    (measurableSet_analyticTree_mem AT s).preimage
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd)).measurable
  have hrkLt_an : ∀ u, AnalyticSet (rkLt u) := fun u ↦
    analyticSet_inter (hmem_y u).analyticSet <|
      analyticSet_union (hmem_y' u).compl.analyticSet <|
        AnalyticSet.iUnion fun k ↦
          analyticSet_inter (hmem_y (u ++ [k])).analyticSet (hrkLe_y'_y_an u (u ++ [k]))
  refine AnalyticSet.iUnion fun n ↦ analyticSet_inter ?_ ?_
  · by_cases hn : n = 0
    · subst hn
      have h : (⋂ i : Fin 0, rkEq (listDecode i) ∩
          {q : Cantor × Cantor × Cantor | q.2.2 i = q.2.1 i}) = Set.univ := by
        ext q; simp only [iInter_of_empty, mem_univ]
      rw [h]
      exact analyticSet_univ
    · have : Nonempty (Fin n) := ⟨⟨0, Nat.pos_of_ne_zero hn⟩⟩
      refine AnalyticSet.iInter fun i ↦ analyticSet_inter (hrkEq_an (listDecode i)) ?_
      have hopen : IsOpen {q : Cantor × Cantor × Cantor | q.2.2 i = q.2.1 i} :=
        isOpen_eq_bool (f := fun q : Cantor × Cantor × Cantor ↦ q.2.2 i)
          (g := fun q : Cantor × Cantor × Cantor ↦ q.2.1 i)
          ((continuous_apply (i : ℕ)).comp (continuous_snd.comp continuous_snd))
          ((continuous_apply (i : ℕ)).comp (continuous_fst.comp continuous_snd))
      exact hopen.measurableSet.analyticSet
  · refine analyticSet_union (hrkLt_an (listDecode n))
      (analyticSet_inter (hrkEq_an (listDecode n)) ?_)
    have h1 : IsOpen {q : Cantor × Cantor × Cantor | q.2.2 n = false} :=
      isOpen_eq_const_discrete (f := fun q : Cantor × Cantor × Cantor ↦ q.2.2 n)
        ((continuous_apply n).comp (continuous_snd.comp continuous_snd)) false
    have h2 : IsOpen {q : Cantor × Cantor × Cantor | q.2.1 n = true} :=
      isOpen_eq_const_discrete (f := fun q : Cantor × Cantor × Cantor ↦ q.2.1 n)
        ((continuous_apply n).comp (continuous_fst.comp continuous_snd)) true
    exact (h1.inter h2).measurableSet.analyticSet

private theorem kondoBetter_iff {A : Set (Cantor × Cantor)} (AT : AnalyticTree A)
    (x y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y))) (y' : Cantor) :
    (x, y, y') ∈ kondoBetter AT ↔
      ∃ (hWF' : WellFounded (ChildRel (AT.mem x y'))) (n : ℕ),
        (∀ i < n,
          treeRank (AT.mem x y') hWF' (listDecode i) =
            treeRank (AT.mem x y) hWF (listDecode i) ∧ y' i = y i) ∧
        (treeRank (AT.mem x y') hWF' (listDecode n) <
            treeRank (AT.mem x y) hWF (listDecode n) ∨
          (treeRank (AT.mem x y') hWF' (listDecode n) =
            treeRank (AT.mem x y) hWF (listDecode n) ∧ y' n = false ∧ y n = true)) := by
  constructor
  · intro hbet
    obtain ⟨n, hn⟩ := mem_iUnion.mp hbet
    have hWF' : WellFounded (ChildRel (AT.mem x y')) := by
      by_cases h0 : n = 0
      · subst h0
        rcases hn.2 with hlt0 | ⟨heq0, _, _⟩
        · rcases hlt0.2 with hnot | hk
          · rw [wellFounded_childRel_iff (AT.prefix_closed x y')]
            rintro ⟨g, hg⟩
            exact hnot (by simpa [listDecode] using hg 0)
          · obtain ⟨k, _, f, hf⟩ := mem_iUnion.mp hk
            exact wellFounded_of_treeHom_nil (AT.prefix_closed x y')
              (by simpa [listDecode] using hf) hWF
        · obtain ⟨f, hf⟩ := heq0.1
          exact wellFounded_of_treeHom_nil (AT.prefix_closed x y')
            (by simpa [listDecode] using hf) hWF
      · have hi0 := mem_iInter.mp hn.1 ⟨0, Nat.pos_of_ne_zero h0⟩
        obtain ⟨f, hf⟩ := hi0.1.1
        exact wellFounded_of_treeHom_nil (AT.prefix_closed x y')
          (by simpa [listDecode] using hf) hWF
    refine ⟨hWF', n, fun i hi ↦ ?_, ?_⟩
    · have hii := mem_iInter.mp hn.1 ⟨i, hi⟩
      obtain ⟨f1, hf1⟩ := hii.1.1
      obtain ⟨f2, hf2⟩ := hii.1.2
      exact ⟨le_antisymm (treeRank_le_of_treeHom hWF' hWF hf1)
        (treeRank_le_of_treeHom hWF hWF' hf2), hii.2⟩
    · rcases hn.2 with hlt | ⟨⟨⟨f1, hf1⟩, ⟨f2, hf2⟩⟩, hb1, hb2⟩
      · left
        rw [treeRank_lt_iff hWF' hWF]
        refine ⟨hlt.1, ?_⟩
        rcases hlt.2 with hnot | hmem_k
        · exact Or.inl hnot
        · right
          obtain ⟨k, hpk, f, hf⟩ := mem_iUnion.mp hmem_k
          exact ⟨k, hpk, treeRank_le_of_treeHom hWF' hWF hf⟩
      · right
        exact ⟨le_antisymm (treeRank_le_of_treeHom hWF' hWF hf1)
          (treeRank_le_of_treeHom hWF hWF' hf2), hb1, hb2⟩
  · rintro ⟨hWF', n, hprev, hlt⟩
    refine mem_iUnion.mpr ⟨n, ?_, ?_⟩
    · refine mem_iInter.mpr fun i ↦ ?_
      obtain ⟨hrk, hbit⟩ := hprev i.val i.isLt
      obtain ⟨g1, hg1⟩ := exists_treeHom_of_treeRank_le (AT.prefix_closed x y') hWF' hWF hrk.le
      obtain ⟨f1, hf1⟩ := exists_decodeListFun g1
      obtain ⟨g2, hg2⟩ := exists_treeHom_of_treeRank_le (AT.prefix_closed x y) hWF hWF' hrk.ge
      obtain ⟨f2, hf2⟩ := exists_decodeListFun g2
      exact ⟨⟨⟨f1, hf1.symm ▸ hg1⟩, ⟨f2, hf2.symm ▸ hg2⟩⟩, hbit⟩
    · rcases hlt with hrk_lt | ⟨hrk_eq, hb1, hb2⟩
      · left
        rw [treeRank_lt_iff hWF' hWF] at hrk_lt
        refine ⟨hrk_lt.1, ?_⟩
        rcases hrk_lt.2 with hnot | ⟨k, hpk, hle⟩
        · exact Or.inl hnot
        · right
          refine mem_iUnion.mpr ⟨k, hpk, ?_⟩
          obtain ⟨g, hg⟩ := exists_treeHom_of_treeRank_le (AT.prefix_closed x y') hWF' hWF hle
          obtain ⟨f, hf⟩ := exists_decodeListFun g
          exact ⟨f, hf.symm ▸ hg⟩
      · right
        obtain ⟨g1, hg1⟩ :=
          exists_treeHom_of_treeRank_le (AT.prefix_closed x y') hWF' hWF hrk_eq.le
        obtain ⟨f1, hf1⟩ := exists_decodeListFun g1
        obtain ⟨g2, hg2⟩ :=
          exists_treeHom_of_treeRank_le (AT.prefix_closed x y) hWF hWF' hrk_eq.ge
        obtain ⟨f2, hf2⟩ := exists_decodeListFun g2
        exact ⟨⟨⟨f1, hf1.symm ▸ hg1⟩, ⟨f2, hf2.symm ▸ hg2⟩⟩, hb1, hb2⟩

/-- **Kondo's `Π¹₁`-Uniformization Theorem on Cantor space**: every coanalytic relation
`Q ⊆ Cantor × Cantor` admits a coanalytic uniformization `Q' ⊆ Q` with the same domain. -/
theorem exists_coanalytic_uniformization
    {Q : Set (Cantor × Cantor)} (hQ : AnalyticSet Qᶜ) :
    ∃ Q' : Set (Cantor × Cantor),
      AnalyticSet Q'ᶜ ∧
      Q' ⊆ Q ∧
      ∀ x : Cantor, (∃ y : Cantor, (x, y) ∈ Q) → ∃! y : Cantor, (x, y) ∈ Q' := by
  obtain ⟨AT⟩ := exists_analyticTree hQ
  have hQ_iff : ∀ x y, (x, y) ∈ Q ↔ WellFounded (ChildRel (AT.mem x y)) := fun x y ↦ by
    rw [wellFounded_childRel_iff (AT.prefix_closed x y)]
    simpa only [not_exists, not_forall, mem_compl_iff, not_not] using (AT.mem_iff x y).not
  let proj : Cantor × Cantor × Cantor → Cantor × Cantor := fun q ↦ (q.1, q.2.1)
  have hproj_cont : Continuous proj :=
    continuous_fst.prodMk (continuous_fst.comp continuous_snd)
  let Q' : Set (Cantor × Cantor) := Q \ (proj '' kondoBetter AT)
  refine ⟨Q', ?_, sdiff_subset, ?_⟩
  · have hcompl : Q'ᶜ = Qᶜ ∪ proj '' kondoBetter AT := by
      ext p; simp only [Q', mem_compl_iff, Set.mem_sdiff, mem_union]; tauto
    rw [hcompl]
    exact analyticSet_union hQ ((kondoBetter_analytic AT).image_of_continuous hproj_cont)
  · intro x ⟨y₀, hy₀⟩
    have hy₀WF : WellFounded (ChildRel (AT.mem x y₀)) := (hQ_iff x y₀).mp hy₀
    let α : ℕ → Ordinal.{0} :=
      fun n ↦ ((kondoMinSeq AT x y₀ hy₀WF (n + 1)).val n (Nat.lt_succ_self n)).1
    let yStar : Cantor :=
      fun n ↦ ((kondoMinSeq AT x y₀ hy₀WF (n + 1)).val n (Nat.lt_succ_self n)).2
    have hwit : ∀ n : ℕ, ∃ (y : Cantor) (hWF : WellFounded (ChildRel (AT.mem x y))),
        ∀ i ≤ n, treeRank (AT.mem x y) hWF (listDecode i) = α i ∧ y i = yStar i := by
      intro n
      obtain ⟨y, hWF, hy⟩ := (kondoMinSeq AT x y₀ hy₀WF (n + 1)).property
      refine ⟨y, hWF, fun i hi ↦ ?_⟩
      have hi' : i < n + 1 := Nat.lt_succ_of_le hi
      have heq := kondoMinSeq_eq AT x y₀ hy₀WF (Nat.succ_le_of_lt hi') i (Nat.lt_succ_self i)
      simpa only [heq, Nat.succ_eq_add_one] using hy i hi'
    have hdec : ∀ {v u : List ℕ}, ChildRel (AT.mem x yStar) v u →
        α (listCode v) < α (listCode u) := by
      rintro v u ⟨hv, k, rfl⟩
      let m := listCode (u ++ [k])
      obtain ⟨ym, hWFm, hym⟩ := hwit m
      have hlen : (u ++ [k]).length ≤ m := length_le_listCode (u ++ [k])
      have hdet : ∀ i < (u ++ [k]).length, x i = x i ∧ yStar i = ym i := fun i hi ↦
        ⟨rfl, (hym i (Nat.le_of_lt (lt_of_lt_of_le hi hlen))).2.symm⟩
      have hvm : AT.mem x ym (u ++ [k]) := (AT.prefix_det hdet).mp hv
      have hum : AT.mem x ym u := AT.prefix_closed x ym (List.prefix_append u [k]) hvm
      have hcu_lt : listCode u < m := listCode_lt_append_singleton u k
      have hrk_v : treeRank (AT.mem x ym) hWFm (u ++ [k]) = α m := by
        simpa [m, listDecode_listCode] using (hym m le_rfl).1
      have hrk_u : treeRank (AT.mem x ym) hWFm u = α (listCode u) := by
        simpa only [listDecode_listCode] using (hym (listCode u) hcu_lt.le).1
      rw [← hrk_v, ← hrk_u]
      exact treeRank_child_lt hWFm hum ⟨hvm, k, rfl⟩
    have hWFStar : WellFounded (ChildRel (AT.mem x yStar)) :=
      Subrelation.wf hdec (InvImage.wf (fun u ↦ α (listCode u)) wellFounded_lt)
    have hyStar_Q : (x, yStar) ∈ Q := (hQ_iff x yStar).mpr hWFStar
    have hrk_le_α : ∀ u : List ℕ, treeRank (AT.mem x yStar) hWFStar u ≤ α (listCode u) := by
      intro u
      induction u using hWFStar.induction with
      | h u ih =>
        by_cases hu : AT.mem x yStar u
        · rw [treeRank_eq_of_mem hWFStar hu]
          refine max_le ?_ (ciSup_le' fun ⟨v, hv⟩ ↦ ?_)
          · let m := listCode u
            obtain ⟨ym, hWFm, hym⟩ := hwit m
            have hlen : u.length ≤ m := length_le_listCode u
            have hum : AT.mem x ym u := (AT.prefix_det fun i hi ↦
              ⟨rfl, (hym i (Nat.le_of_lt (lt_of_lt_of_le hi hlen))).2.symm⟩).mp hu
            have hrk_u : treeRank (AT.mem x ym) hWFm u = α m := by
              simpa [m, listDecode_listCode] using (hym m le_rfl).1
            rw [← hrk_u]
            exact one_le_treeRank_of_mem hWFm hum
          · exact Order.succ_le_of_lt (lt_of_le_of_lt (ih v hv) (hdec hv))
        · rw [treeRank_eq_zero_of_not_mem hWFStar hu]
          exact bot_le
    have hrk_eq_α : ∀ n : ℕ, treeRank (AT.mem x yStar) hWFStar (listDecode n) = α n := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        refine le_antisymm ?_ (kondoMinSeq_min_le AT x y₀ hy₀WF n yStar hWFStar fun i hi ↦
          ⟨ih i hi, rfl⟩)
        simpa only [listCode_listDecode] using hrk_le_α (listDecode n)
    have hyStar_Q' : (x, yStar) ∈ Q' := by
      refine ⟨hyStar_Q, ?_⟩
      rintro ⟨⟨x', y1, y'⟩, hbet, hproj⟩
      have hx' : x' = x := congrArg Prod.fst hproj
      have hy1 : y1 = yStar := congrArg Prod.snd hproj
      rw [hx', hy1] at hbet
      obtain ⟨hWF', n, hprev, hlt⟩ := (kondoBetter_iff AT x yStar hWFStar y').mp hbet
      have hprev' : ∀ i < n, treeRank (AT.mem x y') hWF' (listDecode i) = α i ∧ y' i = yStar i :=
        fun i hi ↦ ⟨(hprev i hi).1.trans (hrk_eq_α i), (hprev i hi).2⟩
      have hle := kondoMinSeq_min_le AT x y₀ hy₀WF n y' hWF' hprev'
      rcases hlt with hrk_lt | ⟨hrk_eq, hb1, hb2⟩
      · rw [hrk_eq_α n] at hrk_lt
        exact not_lt_of_ge hle hrk_lt
      · have hfalse := kondoMinSeq_min_bit AT x y₀ hy₀WF n y' hWF' hprev'
          (hrk_eq.trans (hrk_eq_α n)) hb1
        change yStar n = false at hfalse
        rw [hfalse] at hb2
        exact Bool.false_ne_true hb2
    refine ⟨yStar, hyStar_Q', fun y hy ↦ ?_⟩
    by_contra hne
    have hWFy : WellFounded (ChildRel (AT.mem x y)) := (hQ_iff x y).mp hy.1
    have hdiff : ∃ n : ℕ,
        treeRank (AT.mem x y) hWFy (listDecode n) ≠ α n ∨ y n ≠ yStar n := by
      obtain ⟨n, hn⟩ := Function.ne_iff.mp hne
      exact ⟨n, Or.inr hn⟩
    let n := Nat.find hdiff
    have hn_spec := Nat.find_spec hdiff
    have hprev : ∀ i < n,
        treeRank (AT.mem x y) hWFy (listDecode i) = α i ∧ y i = yStar i := by
      intro i hi
      have hnot := Nat.find_min hdiff hi
      push Not at hnot
      exact hnot
    have hle : α n ≤ treeRank (AT.mem x y) hWFy (listDecode n) :=
      kondoMinSeq_min_le AT x y₀ hy₀WF n y hWFy hprev
    have hbet : (x, y, yStar) ∈ kondoBetter AT := by
      rw [kondoBetter_iff AT x y hWFy yStar]
      refine ⟨hWFStar, n, fun i hi ↦
        ⟨(hrk_eq_α i).trans (hprev i hi).1.symm, (hprev i hi).2.symm⟩, ?_⟩
      by_cases heq : treeRank (AT.mem x y) hWFy (listDecode n) = α n
      · right
        have hyn : y n ≠ yStar n := hn_spec.resolve_left (not_not.mpr heq)
        have hbf : yStar n = false ∧ y n = true := by
          cases h1 : y n <;> cases h2 : yStar n
          · exact absurd (h1.trans h2.symm) hyn
          · have hf := kondoMinSeq_min_bit AT x y₀ hy₀WF n y hWFy hprev heq h1
            change yStar n = false at hf
            rw [hf] at h2
            exact absurd h2 Bool.false_ne_true
          · exact ⟨rfl, rfl⟩
          · exact absurd (h1.trans h2.symm) hyn
        exact ⟨(hrk_eq_α n).trans heq.symm, hbf.1, hbf.2⟩
      · left
        rw [hrk_eq_α n]
        exact lt_of_le_of_ne hle (Ne.symm heq)
    exact hy.2 ⟨(x, y, yStar), hbet, rfl⟩

end TopologyByExample.DescriptiveSetTheory
