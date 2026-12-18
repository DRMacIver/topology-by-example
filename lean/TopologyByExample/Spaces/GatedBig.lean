/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Operators.ColimitPower
public import TopologyByExample.Operators.CompactChain
public import TopologyByExample.Operators.HairyColimit
public import TopologyByExample.Spaces.GatedBeta
public import TopologyByExample.Spaces.GatedBigCore
public import TopologyByExample.Spaces.GatedRealise
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.LeafBundle028
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# Large-cardinality gated continuum and its derived spaces

Running the transfinite gated iteration over `ω₁` with `BigBlock := Set ℝ → I` (of cardinality
`2^(2^𝔠) > 2^𝔠`) at every stage produces a compact Hausdorff space `GatedBig.Space` which is:
* connected and locally connected;
* sequentially discrete and containing `βℕ` in every infinite closed set;
* satisfying the countable chain condition in all finite powers (via Marczewski's theorem on the
  Tychonoff cube `I^κ` and the open-preimage parametrisation `Rich`);
* of cardinality strictly greater than `2^𝔠` (and hence non-separable).

Combining `GatedBig.Space` with `ColimitPower`, `CompactChain`, and `HairyColimit` yields five
base spaces covering compact, locally compact `σ`-compact, and meagre `σ`-compact regimes in both
ccc and non-ccc cardinality `> 2^𝔠` sectors.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.GatedBig

open Gated Gated.Iteration

/-- Ambient product: initial `BigBlock` and one `BigBlock` per countable ordinal. -/
abbrev BigA : Type := BigBlock × (OmegaOne → BigBlock)

/-- A rule prescribing the new `BigBlock` at each countable ordinal stage. -/
abbrev BigRule : Type := OmegaOne → BigA → BigBlock

private theorem two_to_c_ge_aleph0' : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- All coordinates of `BigA` can be indexed by `BigIdx = Set ℝ`. -/
theorem exists_sep_BigA :
    ∃ sep : BigIdx → C(BigA, I), Function.Injective (fun x ↦ fun i ↦ sep i x) := by
  have hω : #OmegaOne ≤ 2 ^ 𝔠 :=
    (OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum).trans (cantor 𝔠).le
  have htot : #(BigIdx ⊕ (OmegaOne × BigIdx)) ≤ #BigIdx := by
    simp only [mk_sum, mk_prod, lift_id, mk_bigIdx]
    exact add_le_of_le two_to_c_ge_aleph0' le_rfl
      (mul_le_of_le two_to_c_ge_aleph0' hω le_rfl)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp htot
  let f : (BigIdx ⊕ (OmegaOne × BigIdx)) → C(BigA, I)
    | .inl i => ⟨fun x ↦ x.1 i, (continuous_apply i).comp continuous_fst⟩
    | .inr (a, i) => ⟨fun x ↦ x.2 a i, (continuous_apply i).comp
        ((continuous_apply a).comp continuous_snd)⟩
  refine ⟨fun i ↦ f (Function.invFun e i), ?_⟩
  intro x y he
  have eq (j) : f j x = f j y := by
    simpa only [Function.leftInverse_invFun e.injective j] using congrFun he (e j)
  exact Prod.ext (funext fun i ↦ eq (.inl i)) (funext fun a ↦ funext fun i ↦ eq (.inr (a, i)))

/-! ### 1. Marczewski's theorem for Tychonoff cubes `κ → I` -/

/-- Every Tychonoff cube `κ → I` satisfies the countable chain condition. -/
theorem ccc_pi_I (κ : Type) :
    ∀ S : Set (Set (κ → I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis I
  let Bne : Set (Set I) := {b ∈ B | b.Nonempty}
  have hBne_cnt : Bne.Countable := hBcnt.mono fun _ h ↦ h.1
  let cyl (F : Finset (κ × Bne)) : Set (κ → I) := {x | ∀ p ∈ F, x p.1 ∈ p.2.val}
  let Func (F : Finset (κ × Bne)) : Prop :=
    ∀ i b₁ b₂, (i, b₁) ∈ F → (i, b₂) ∈ F → b₁ = b₂
  have hcyl_ne : ∀ F : Finset (κ × Bne), Func F → (cyl F).Nonempty := by
    intro F hF
    let y : κ → I := fun i ↦
      if h : ∃ b : Bne, (i, b) ∈ F then h.choose.property.2.some else 0
    refine ⟨y, ?_⟩
    rintro ⟨i, b⟩ hib
    have hex : ∃ b' : Bne, (i, b') ∈ F := ⟨b, hib⟩
    have heq : hex.choose = b := hF i hex.choose b hex.choose_spec hib
    change y i ∈ b.val
    simp only [y, dite_eq_left hex, heq]
    exact b.property.2.some_mem
  have hcyl_ind : ∀ k : ℕ, ∀ C : Set (Finset (κ × Bne)),
      (∀ F ∈ C, F.card = k ∧ Func F) →
      C.PairwiseDisjoint cyl → C.Countable := by
    intro k
    induction k with
    | zero =>
      intro C hC _
      refine (countable_singleton (∅ : Finset (κ × Bne))).mono fun F hFC ↦ ?_
      exact Finset.card_eq_zero.1 (hC F hFC).1
    | succ k ih =>
      intro C hC hdisj
      by_cases hCe : C = ∅
      · rw [hCe]; exact countable_empty
      · obtain ⟨F₀, hF₀C⟩ := Set.ne_empty_iff_nonempty.1 hCe
        let supp₀ : Finset κ := F₀.image Prod.fst
        have hcover : C ⊆ {F₀} ∪ ⋃ i ∈ supp₀, ⋃ b : Bne, {F ∈ C | (i, b) ∈ F} := by
          intro F hFC
          by_cases hFF₀ : F = F₀
          · exact Or.inl hFF₀
          · right
            have hdisjF : Disjoint (cyl F₀) (cyl F) := hdisj hF₀C hFC (Ne.symm hFF₀)
            have hex : ∃ i ∈ supp₀, ∃ b : Bne, (i, b) ∈ F := by
              by_contra hno
              push Not at hno
              obtain ⟨x₀, hx₀⟩ := hcyl_ne F₀ (hC F₀ hF₀C).2
              obtain ⟨x, hx⟩ := hcyl_ne F (hC F hFC).2
              let y : κ → I := fun i ↦ if i ∈ supp₀ then x₀ i else x i
              have hy₀ : y ∈ cyl F₀ := by
                intro p hp
                have hi : p.1 ∈ supp₀ := Finset.mem_image_of_mem Prod.fst hp
                simpa [y, hi] using hx₀ p hp
              have hy : y ∈ cyl F := by
                intro p hp
                have hni : p.1 ∉ supp₀ := fun hi ↦ hno p.1 hi p.2 hp
                simpa [y, hni] using hx p hp
              exact Set.disjoint_left.1 hdisjF hy₀ hy
            obtain ⟨i, hi, b, hib⟩ := hex
            exact mem_biUnion hi (mem_iUnion.2 ⟨b, hFC, hib⟩)
        have : Countable Bne := countable_coe_iff.2 hBne_cnt
        refine ((countable_singleton F₀).union (supp₀.countable_toSet.biUnion fun i _ ↦
          countable_iUnion fun b : Bne ↦ ?_)).mono hcover
        let Csub : Set (Finset (κ × Bne)) := {F ∈ C | (i, b) ∈ F}
        let eraseIb (F : Finset (κ × Bne)) : Finset (κ × Bne) := F.erase (i, b)
        have hinj : InjOn eraseIb Csub := by
          intro F₁ hF₁ F₂ hF₂ heq
          have h1 : insert (i, b) (F₁.erase (i, b)) = F₁ := Finset.insert_erase hF₁.2
          have h2 : insert (i, b) (F₂.erase (i, b)) = F₂ := Finset.insert_erase hF₂.2
          rw [← h1, ← h2]
          exact congrArg (insert (i, b)) heq
        have hC' : (eraseIb '' Csub).Countable := by
          refine ih (eraseIb '' Csub) ?_ ?_
          · rintro _ ⟨F, ⟨hFC, hib⟩, rfl⟩
            refine ⟨by rw [Finset.card_erase_of_mem hib, (hC F hFC).1]; omega, ?_⟩
            intro j b₁ b₂ h1 h2
            exact (hC F hFC).2 j b₁ b₂ (Finset.mem_of_mem_erase h1) (Finset.mem_of_mem_erase h2)
          · rintro _ ⟨F₁, ⟨hF₁C, hib₁⟩, rfl⟩ _ ⟨F₂, ⟨hF₂C, hib₂⟩, rfl⟩ hne
            have hFne : F₁ ≠ F₂ := fun e ↦ hne (congrArg eraseIb e)
            change Disjoint (cyl (eraseIb F₁)) (cyl (eraseIb F₂))
            rw [Set.disjoint_left]
            intro x hx₁ hx₂
            obtain ⟨t, ht⟩ := b.property.2
            let y : κ → I := Function.update x i t
            have hy₁ : y ∈ cyl F₁ := by
              rintro ⟨j, c⟩ hjc
              by_cases hji : j = i
              · subst hji
                have hcb : c = b := (hC F₁ hF₁C).2 j c b hjc hib₁
                subst hcb
                simpa [y] using ht
              · have hne' : (j, c) ≠ (i, b) := fun h ↦ hji (congrArg Prod.fst h)
                simpa [y, Function.update_of_ne hji] using
                  hx₁ (j, c) (Finset.mem_erase.2 ⟨hne', hjc⟩)
            have hy₂ : y ∈ cyl F₂ := by
              rintro ⟨j, c⟩ hjc
              by_cases hji : j = i
              · subst hji
                have hcb : c = b := (hC F₂ hF₂C).2 j c b hjc hib₂
                subst hcb
                simpa [y] using ht
              · have hne' : (j, c) ≠ (i, b) := fun h ↦ hji (congrArg Prod.fst h)
                simpa [y, Function.update_of_ne hji] using
                  hx₂ (j, c) (Finset.mem_erase.2 ⟨hne', hjc⟩)
            exact Set.disjoint_left.1 (hdisj hF₁C hF₂C hFne) hy₁ hy₂
        exact countable_of_injective_of_countable_image hinj hC'
  -- Now reduce any pairwise disjoint family `S` of nonempty open sets in `κ → I` to `cyl F`.
  intro S hSo hSd
  have hpick : ∀ s : S, ∃ F : Finset (κ × Bne), Func F ∧ cyl F ⊆ s.val := by
    rintro ⟨s, hs⟩
    obtain ⟨hso, ⟨x, hxs⟩⟩ := hSo s hs
    obtain ⟨J, W, hW, hJW⟩ := isOpen_pi_iff.1 hso x hxs
    have hcoord : ∀ i : κ, i ∈ J → ∃ b : Bne, x i ∈ b.val ∧ b.val ⊆ W i := by
      intro i hi
      obtain ⟨b, hbB, hxb, hbW⟩ := hBbasis.exists_subset_of_mem_open (hW i hi).2 (hW i hi).1
      exact ⟨⟨b, hbB, x i, hxb⟩, hxb, hbW⟩
    let F : Finset (κ × Bne) := J.attach.image fun p ↦ (p.val, (hcoord p.val p.property).choose)
    refine ⟨F, ?_, ?_⟩
    · intro i b₁ b₂ h1 h2
      obtain ⟨p₁, _, hp₁⟩ := Finset.mem_image.1 h1
      obtain ⟨p₂, _, hp₂⟩ := Finset.mem_image.1 h2
      have heq : p₁ = p₂ := Subtype.ext ((congrArg Prod.fst hp₁).trans (congrArg Prod.fst hp₂).symm)
      subst heq
      exact (congrArg Prod.snd hp₁).symm.trans (congrArg Prod.snd hp₂)
    · intro y hy
      apply hJW
      intro i hi
      have hiJ : i ∈ J := Finset.mem_coe.1 hi
      have hmem : (i, (hcoord i hiJ).choose) ∈ F :=
        Finset.mem_image.2 ⟨⟨i, hiJ⟩, Finset.mem_attach _ _, rfl⟩
      exact (hcoord i hiJ).choose_spec.2 (hy _ hmem)
  choose f hfFunc hfSub using hpick
  have hf_inj : Function.Injective f := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx⟩ := hcyl_ne (f s₁) (hfFunc s₁)
    have hx2 : x ∈ cyl (f s₂) := heq ▸ hx
    exact Set.disjoint_left.1 (hSd s₁.property s₂.property hne) (hfSub s₁ hx) (hfSub s₂ hx2)
  have hf_disj : (range f).PairwiseDisjoint cyl := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg f e)
    change Disjoint (cyl (f s₁)) (cyl (f s₂))
    exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).mono (hfSub s₁) (hfSub s₂)
  have hrange_cnt : (range f).Countable := by
    have hcov : range f = ⋃ k : ℕ, {F ∈ range f | F.card = k} := by
      ext F; simp only [mem_range, Subtype.exists, mem_iUnion, mem_ofPred_eq, exists_and_left,
          ↓existsAndEq, and_true]
    rw [hcov]
    refine countable_iUnion fun k ↦ hcyl_ind k {F ∈ range f | F.card = k} ?_ ?_
    · rintro _ ⟨⟨s, rfl⟩, hcard⟩; exact ⟨hcard, hfFunc s⟩
    · exact hf_disj.subset fun _ h ↦ h.1
  have hSc : Countable S :=
    (countable_coe_iff.2 hrange_cnt).of_equiv _ (Equiv.ofInjective f hf_inj).symm
  exact countable_coe_iff.1 hSc

/-- Every finite power `Fin n → BigA` satisfies the countable chain condition. -/
private theorem ccc_pow_BigA (n : ℕ) :
    ∀ S : Set (Set (Fin n → BigA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let κ : Type := Fin n × (BigIdx ⊕ (OmegaOne × BigIdx))
  let e : (Fin n → BigA) ≃ₜ (κ → I) :=
    { toFun := fun x p ↦ match p.2 with
        | .inl i => (x p.1).1 i
        | .inr (a, i) => (x p.1).2 a i
      invFun := fun y k ↦ (fun i ↦ y (k, Sum.inl i), fun a i ↦ y (k, Sum.inr (a, i)))
      left_inv := fun x ↦ by funext k; exact Prod.ext rfl rfl
      right_inv := fun y ↦ by funext ⟨k, p⟩; cases p <;> rfl
      continuous_toFun := by
        apply continuous_pi
        rintro ⟨k, p⟩
        cases p with
        | inl i => exact (continuous_apply i).comp (continuous_fst.comp (continuous_apply k))
        | inr ai => exact (continuous_apply ai.2).comp ((continuous_apply ai.1).comp
            (continuous_snd.comp (continuous_apply k)))
      continuous_invFun := by
        apply continuous_pi
        intro k
        refine (continuous_pi fun i ↦ continuous_apply (k, Sum.inl i)).prodMk
          (continuous_pi fun a ↦ continuous_pi fun i ↦ continuous_apply (k, Sum.inr (a, i))) }
  intro S hSo hSd
  let g : S → Set (κ → I) := fun s ↦ e.symm ⁻¹' s.val
  have hg_inj : Function.Injective g := fun s₁ s₂ heq ↦ Subtype.ext <| by
    ext x; have := Set.ext_iff.1 heq (e x); simpa only [mem_preimage, Homeomorph.symm_apply_apply,
        g] using this
  have hrc := ccc_pi_I κ (range g)
    (by
      rintro _ ⟨s, rfl⟩
      obtain ⟨ho, ⟨x, hx⟩⟩ := hSo s.val s.property
      exact ⟨ho.preimage e.symm.continuous, ⟨e x, by simpa [g] using hx⟩⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun h ↦ hne (congrArg g h)
      exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).preimage e.symm)
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

/-! ### 2. Transfinite iteration over `OmegaOne` with `BigBlock` -/

section Iteration

variable {P Q R : Set OmegaOne} (f : BigRule)

/-- Forget the blocks outside a given index set `P`. -/
def bcut (P : Set OmegaOne) (x : BigA) : BigA := by
  classical
  exact (x.1, fun i ↦ if i ∈ P then x.2 i else 0)

theorem continuous_bcut (P : Set OmegaOne) : Continuous (bcut P) := by
  classical
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases hi : i ∈ P
  · simpa [hi, Function.comp_def] using
      (continuous_apply i (A := fun _ : OmegaOne ↦ BigBlock)).comp
        (continuous_snd (X := BigBlock))
  · simp only [hi, ↓reduceIte, continuous_const]

theorem bcut_bcut (h : Q ⊆ P) (x : BigA) : bcut Q (bcut P x) = bcut Q x := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i ∈ Q
  · simp only [bcut, hi, ↓reduceIte, h hi]
  · simp only [bcut, hi, ↓reduceIte]

/-- The compact prefix determined by `f` on `P`. -/
def BK (f : BigRule) (P : Set OmegaOne) : Set BigA :=
  closure (range fun x ↦ bcut P (x.1, fun i ↦ f i x))

instance instCompactSpaceBK (P) : CompactSpace (BK f P) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- Parametrisation of the prefix `BK f P`. -/
def bparam (P) (x : BigA) : BK f P :=
  ⟨bcut P (x.1, fun i ↦ f i x), subset_closure (mem_range_self x)⟩

theorem bcut_image (h : Q ⊆ P) : bcut Q '' BK f P = BK f Q := by
  apply Subset.antisymm
  · exact (image_closure_subset_closure_image (continuous_bcut Q)).trans
      (closure_mono (by
        rw [← range_comp]
        simp only [Function.comp_def, bcut_bcut h]
        exact Subset.rfl))
  · refine closure_minimal ?_ ((continuous_bcut Q).isClosedMap _ isClosed_closure)
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (bparam f P x).property, bcut_bcut h _⟩

theorem bfixed (p : BK f P) : bcut P p.val = p.val := by
  refine closure_minimal ?_ (isClosed_eq (continuous_bcut P) continuous_id) p.property
  rintro _ ⟨x, rfl⟩
  exact bcut_bcut Subset.rfl _

/-- Restriction to an earlier stage. -/
def brestrict (h : Q ⊆ P) : C(BK f P, BK f Q) :=
  ⟨fun p ↦ ⟨bcut Q p.val, bcut_image f h ▸ (mem_image_of_mem (bcut Q) p.property)⟩,
    ((continuous_bcut Q).comp continuous_subtypeVal).subtype_mk _⟩

theorem bonto (h : Q ⊆ P) : Function.Surjective (brestrict f h) := by
  intro q
  obtain ⟨p, hp, he⟩ := (show q.val ∈ bcut Q '' BK f P by rw [bcut_image f h]; exact q.property)
  exact ⟨⟨p, hp⟩, Subtype.ext he⟩

theorem brestrict_comp (h : Q ⊆ P) (g : R ⊆ Q) (p : BK f P) :
    brestrict f g (brestrict f h p) = brestrict f (g.trans h) p :=
  Subtype.ext (bcut_bcut g _)

theorem brestrict_bparam (h : Q ⊆ P) (x : BigA) :
    brestrict f h (bparam f P x) = bparam f Q x :=
  Subtype.ext (bcut_bcut h _)

/-- Inductive invariants for each prefix stage. -/
structure BGood (f : BigRule) (P : Set OmegaOne) : Prop where
  /-- Connectedness. -/
  conn : ConnectedSpace (BK f P)
  /-- Local connectedness. -/
  loc : LocallyConnectedSpace (BK f P)
  /-- Every completed earlier stage has connected fibers. -/
  mono : ∀ i, ∀ h : Iic i ⊆ P, HasConnectedFibers (brestrict f h)
  /-- Open sets are reached on an open set of parameters. -/
  dense : Rich (bparam f P)

section Limit

variable [Nonempty P] (lo : IsLowerSet P)
include lo

private theorem bseparate (p q : BK f P)
    (e : ∀ i : P, brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) p =
      brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) q) : p = q := by
  apply Subtype.ext
  refine Prod.ext (congrArg (fun p : BK f (Iic (Classical.arbitrary P).val) ↦ p.val.1)
    (e (Classical.arbitrary P))) ?_
  funext i
  by_cases hi : i ∈ P
  · have he := congrArg (fun p : BK f (Iic i) ↦ p.val.2 i) (e ⟨i, hi⟩)
    simpa only [brestrict, bcut, mem_Iic, ContinuousMap.coe_mk, Std.le_refl, ↓reduceIte] using he
  · rw [← bfixed f p, ← bfixed f q]
    simp only [bcut, hi, ↓reduceIte]

private theorem bdistinguish {U V : Set (BK f P)} (hu : IsCompact U) (hv : IsCompact V)
    (hd : Disjoint U V) :
    ∃ i : P, ∀ x ∈ U, ∀ y ∈ V, brestrict f
      (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) x ≠
      brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) y := by
  let r (i : P) := brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  let W (i : P) := {p : BK f P × BK f P | r i p.1 ≠ r i p.2}
  have hw (i) : IsOpen (W i) := isOpen_ne_fun ((r i).continuous.comp continuous_fst)
    ((r i).continuous.comp continuous_snd)
  have cov : U ×ˢ V ⊆ ⋃ i, W i := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    by_contra hn
    have he : x = y := bseparate f lo x y fun i ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)
    exact disjoint_left.mp hd hx (he.symm ▸ hy)
  have hm : Monotone W := by
    intro i j hij p hp e
    exact hp ((brestrict_comp f _ (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij)) p.1).symm.trans
      ((congrArg (brestrict f (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij))) e).trans
        (brestrict_comp f _ _ p.2)))
  obtain ⟨i, hi⟩ := (hu.prod hv).elim_directed_cover W hw cov hm.directed_le
  exact ⟨i, fun x hx y hy ↦ hi (show (x, y) ∈ U ×ˢ V from ⟨hx, hy⟩)⟩

private theorem bconnected_image {F : Set (BK f P)} (hc : IsClosed F)
    (H : ∀ i : P, IsPreconnected
      (brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) '' F)) :
    IsPreconnected F := by
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv h hn hm
  by_contra he
  have hd : Disjoint (F ∩ U) (F ∩ V) :=
    disjoint_left.mpr fun x hx hy ↦ he ⟨x, hx.1, hx.2, hy.2⟩
  obtain ⟨i, hi⟩ := bdistinguish f lo (hc.inter hu).isCompact (hc.inter hv).isCompact hd
  let r := brestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  have cov : r '' F ⊆ r '' (F ∩ U) ∪ r '' (F ∩ V) := by
    rw [← image_union, ← inter_union_distrib_left, inter_eq_self_of_subset_left h]
  obtain ⟨_, _, ⟨x, hx, rfl⟩, y, hy, e⟩ := isPreconnected_closed_iff.mp (H i)
    _ _ (r.continuous.isClosedMap _ (hc.inter hu)) (r.continuous.isClosedMap _ (hc.inter hv))
    cov ((hn.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
    ((hm.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
  exact hi x hx y hy e.symm

theorem blimitGood (H : ∀ i ∈ P, BGood f (Iic i)) : BGood f P := by
  let h (i : P) : Iic i.val ⊆ P := fun _ h ↦ lo h i.property
  let r (i : P) := brestrict f (h i)
  have mono (i : P) : HasConnectedFibers (r i) := by
    intro x
    apply bconnected_image f lo (isClosed_singleton.preimage (r i).continuous)
    intro j
    rcases le_total i j with e | e
    · let u := Iic_subset_Iic.mpr (show i.val ≤ j.val from e)
      have he : r j '' (r i ⁻¹' {x}) = brestrict f u ⁻¹' {x} := by
        ext z
        constructor
        · rintro ⟨p, hp, rfl⟩; exact (brestrict_comp f (h j) u p).trans hp
        · intro hz
          obtain ⟨p, rfl⟩ := bonto f (h j) z
          exact ⟨p, (brestrict_comp f (h j) u p).symm.trans hz, rfl⟩
      rw [he]
      exact (H j j.property).mono i u _
    · let u := Iic_subset_Iic.mpr (show j.val ≤ i.val from e)
      apply Set.Subsingleton.isPreconnected
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      exact (brestrict_comp f (h i) u p).symm.trans
        ((congrArg (brestrict f u) ((show r i p = x from hp).trans
          (show r i q = x from hq).symm)).trans (brestrict_comp f (h i) u q))
  have basis (x : BK f P) (U : Set (BK f P)) (hu : U ∈ 𝓝 x) :
      ∃ (i : P) (V : Set (BK f (Iic i.val))), IsOpen V ∧ r i x ∈ V ∧ r i ⁻¹' V ⊆ U := by
    obtain ⟨i, hi⟩ := bdistinguish f lo (isCompact_singleton (x := x))
      (isOpen_interior (s := U)).isClosed_compl.isCompact
      (disjoint_singleton_left.mpr (not_not.mpr (mem_interior_iff_mem_nhds.mpr hu)))
    exact ⟨i, _, ((r i).continuous.isClosedMap _ isOpen_interior.isClosed_compl).isOpen_compl,
      fun ⟨y, hy, he⟩ ↦ hi x rfl y hy he.symm, fun y hy ↦ interior_subset
        (by_contra fun hn ↦ hy (mem_image_of_mem _ hn))⟩
  refine ⟨?_, ?_, fun i hi ↦ mono ⟨i, hi (mem_Iic.mpr le_rfl)⟩, ?_⟩
  · have : Nonempty (BK f P) := ⟨bparam f P 0⟩
    have : PreconnectedSpace (BK f P) := by
      constructor
      apply bconnected_image f lo isClosed_univ
      intro i
      have := (H i i.property).conn
      rw [image_univ, range_eq_univ.mpr (bonto f _)]
      exact isPreconnected_univ
    exact { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  · apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
    intro x U hu
    obtain ⟨i, V, hv, hx, hvu⟩ := basis x U hu
    obtain ⟨W, hwv, hw, hxw, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (H i i.property).loc _ V (hv.mem_nhds hx)
    exact ⟨_, (preimage_mono hwv).trans hvu, hw.preimage (r i).continuous, hxw, ⟨⟨x, hxw⟩,
      isPreconnected_preimage_of_connectedFibers (r i).continuous.isClosedMap (mono i)
        hc.isPreconnected (by rw [range_eq_univ.mpr (bonto f (h i))]; exact subset_univ _)⟩⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨i, V, hv, hx, hvu⟩ := basis x U (hu.mem_nhds hx)
    apply ((H i i.property).dense V hv ⟨_, hx⟩).mono
    exact interior_mono fun p hp ↦ hvu (show r i (bparam f P p) ∈ V by
      unfold r; rw [brestrict_bparam]; exact hp)

end Limit

private theorem bappend_rich {X : Type} [TopologicalSpace X] (g : BigA → X)
    (hg : Rich g) (i : OmegaOne) (ind : ∀ x, g (bcut (Iio i) x) = g x) :
    Rich (fun p : BigA ↦ (g p, p.2 i)) := by
  classical
  rintro U ho ⟨⟨x, t⟩, h⟩
  obtain ⟨V, hv, W, hw, sub⟩ := mem_prod_iff.mp (show U ∈ 𝓝 x ×ˢ 𝓝 t by
    rw [← nhds_prod_eq]; exact ho.mem_nhds h)
  obtain ⟨p, hp⟩ := hg _ isOpen_interior ⟨x, mem_interior_iff_mem_nhds.mpr hv⟩
  let q : BigA := (p.1, Function.update p.2 i t)
  let replace (z : BigA) : BigA := (z.1, Function.update z.2 i (p.2 i))
  have hc : Continuous replace := by
    refine continuous_fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp only [update_self, continuous_const]
    · simpa [Function.update_of_ne e, Function.comp_def] using
        (continuous_apply j (A := fun _ : OmegaOne ↦ BigBlock)).comp
          (continuous_snd (X := BigBlock))
  have eq : replace q = p := by simp only [update_idem, update_eq_self, Prod.mk.eta, replace, q]
  have he (z : BigA) : g (replace z) = g z := by
    rw [← ind (replace z), ← ind z]
    congr 1
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp only [bcut, mem_Iio, lt_self_iff_false, ↓reduceIte]
    · simp only [bcut, mem_Iio, ne_eq, e, not_false_eq_true, update_of_ne, replace]
  have ht : q.2 i = t := by simp only [update_self, q]
  refine ⟨q, mem_interior_iff_mem_nhds.mpr ?_⟩
  have hm := (hc.tendsto q) (isOpen_interior.mem_nhds (eq.symm ▸ hp :
    replace q ∈ interior (g ⁻¹' interior V)))
  have hn := ((continuous_apply i (A := fun _ : OmegaOne ↦ BigBlock)).comp
    (continuous_snd (X := BigBlock))).tendsto q
  filter_upwards [hm, hn (show W ∈ 𝓝 (q.2 i) by rw [ht]; exact hw)] with z hz hz'
  exact sub ⟨interior_subset (show g z ∈ interior V by
    rw [← he]; exact (interior_subset hz : replace z ∈ g ⁻¹' interior V)), hz'⟩

private theorem brealise {X : Type} [TopologicalSpace X] [CompactSpace X]
    {e : X → BigA} (hc : Continuous e) (hi : Function.Injective e)
    {u : BigA → X} (hu : Rich u) (he : ∀ x, e (u x) = (bparam f P x).val) :
    ∃ H : X ≃ₜ BK f P, (∀ p, (H p).val = e p) ∧ Rich (bparam f P) := by
  have eq : range e = BK f P := by
    refine Subset.antisymm ?_ (closure_minimal (by rintro _ ⟨x, rfl⟩; exact ⟨_, he x⟩)
      (isCompact_range hc).isClosed)
    rintro _ ⟨p, rfl⟩
    have h := image_closure_subset_closure_image hc (mem_image_of_mem e (hu.dense p))
    refine closure_mono ?_ h
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact ⟨x, (he x).symm⟩
  let H := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr eq)
  refine ⟨H, fun _ ↦ rfl, ?_⟩
  have heq : bparam f P = H ∘ u := funext fun x ↦ Subtype.ext (he x).symm
  rw [heq]
  exact fun U ho hn ↦ hu _ (ho.preimage H.continuous) (hn.preimage H.surjective)

private theorem bemptyGood : BGood f ∅ := by
  have : LocallyPathConnectedSpace I := UnitInterval.locallyPathConnectedSpace
  let e (p : BigBlock) : BigA := (p, 0)
  have hu : Rich (Prod.fst : BigA → BigBlock) := by
    rintro U ho ⟨x, hx⟩
    exact ⟨(x, 0), mem_interior_iff_mem_nhds.mpr
      ((ho.preimage continuous_fst).mem_nhds
        (show (x, 0) ∈ (Prod.fst : BigA → BigBlock) ⁻¹' U from hx))⟩
  obtain ⟨H, _, hd⟩ := brealise (f := f) (P := ∅) (e := e)
    (continuous_id.prodMk continuous_const) (fun _ _ h ↦ congrArg Prod.fst h)
    hu (fun x ↦ by ext <;> simp [e, bparam, bcut])
  refine ⟨H.surjective.connectedSpace H.continuous,
    H.symm.isOpenEmbedding.locallyConnectedSpace, fun i h ↦ ?_, hd⟩
  exact (h (mem_Iic.mpr le_rfl)).elim

private def bprior (i : OmegaOne) (x : BigA) : BigA := (bparam f (Iio i) x).val

private def BCausal : Prop := ∀ i x, bprior f i (bcut (Iio i) x) = bprior f i x

private def bbundle (g : BigA → BigA) (h : ConnectedSpace ↥(closure (range g)) ∧
    LocallyConnectedSpace ↥(closure (range g))) : BigStage where
  carrier := ↥(closure (range g))
  comp := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  conn := h.1
  loc := h.2
  sep := fun i ↦ ⟨fun x ↦ exists_sep_BigA.choose i x.val,
    (exists_sep_BigA.choose i).continuous.comp continuous_subtypeVal⟩
  inj := fun _ _ e ↦ Subtype.ext (exists_sep_BigA.choose_spec e)

private def bextend (X : BigStage) : Σ Y : BigStage, Σ b : BigStep X Y, BigParam b :=
  ⟨_, _, Classical.choice (nextBigStage X).choose_spec.choose_spec⟩

private def bgenerate (g : BigA → BigA) : BigA → BigBlock → BigBlock := by
  classical
  exact if h : ConnectedSpace ↥(closure (range g)) ∧ LocallyConnectedSpace ↥(closure (range g))
    then fun x t i ↦ (bextend (bbundle g h)).1.sep i
      ((bextend (bbundle g h)).2.2.lift (⟨g x, subset_closure (mem_range_self x)⟩, t))
    else fun _ _ ↦ 0

private theorem brecursion :
    ∃ f : BigRule, BCausal f ∧
      ∀ i x, f i x = bgenerate (bprior f i) (bcut (Iio i) x) (x.2 i) := by
  classical
  let F (i : OmegaOne) (r : ∀ j, j < i → BigA → BigBlock) (x : BigA) :=
    bgenerate (fun p ↦ (p.1, fun j ↦ if h : j < i then r j h p else 0))
      (bcut (Iio i) x) (x.2 i)
  let f := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ BigA → BigBlock) F
  have he (i : OmegaOne) (x : BigA) :
      f i x = bgenerate (bprior f i) (bcut (Iio i) x) (x.2 i) := by
    have eq : f i = F i (fun j _ ↦ f j) := wellFounded_lt.fix_eq _ _
    rw [eq]
    unfold F
    congr 2
    funext p
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j < i <;> simp [bprior, bparam, bcut, e]
  refine ⟨f, ?_, he⟩
  intro i x
  refine Prod.ext rfl (funext fun j ↦ ?_)
  by_cases e : j < i
  · have h : f j (bcut (Iio i) x) = f j x := by
      rw [he, he j x, bcut_bcut (Iio_subset_Iio e.le)]
      simp only [bcut, mem_Iio, e, ↓reduceIte]
    simpa only [bprior, bparam, bcut, mem_Iio, e, ↓reduceIte] using h
  · simp only [bprior, bparam, bcut, mem_Iio, e, ↓reduceIte]

/-- At stage `i`, every converging sequence is eventually fixed on all previous blocks. -/
def BStops (i : OmegaOne) : Prop :=
  ∀ (v : ℕ → BK f (Iic i)) (p : BK f (Iic i)), Tendsto v atTop (𝓝 p) →
    ∀ᶠ n in atTop, bcut (Iio i) (v n).val = bcut (Iio i) p.val

/-- Binary colourings of a subsequence extend whenever projection to earlier stages separates it. -/
def BColours (i : OmegaOne) : Prop :=
  ∀ v : ℕ → BK f (Iic i), Function.Injective (fun n ↦ bcut (Iio i) (v n).val) →
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(BK f (Iic i), I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0)

private theorem bsuccessor (i : OmegaOne) (h : BGood f (Iio i))
    (ind : BCausal f)
    (eq : ∀ x, f i x = bgenerate (bprior f i) (bcut (Iio i) x) (x.2 i)) :
    BGood f (Iic i) ∧ BStops f i ∧ BColours f i := by
  classical
  let X := bbundle (bprior f i) ⟨h.conn, h.loc⟩
  let Y := (bextend X).1
  let b : BigStep X Y := (bextend X).2.1
  let L : BigParam b := (bextend X).2.2
  let old : Y → BK f (Iio i) := b.f
  let z (y : Y) (k : BigIdx) := Y.sep k y
  let e (y : Y) : BigA := ((old y).val.1, Function.update (old y).val.2 i (z y))
  have hc : Continuous e := by
    have c : Continuous (fun y ↦ (old y).val) := continuous_subtypeVal.comp b.f.continuous
    refine c.fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases hj : j = i
    · subst j
      simp only [Function.update_self]
      exact continuous_pi fun k ↦ (Y.sep k).continuous
    · simp only [Function.update_of_ne hj]
      exact (continuous_apply j).comp c.snd
  have hi : Function.Injective e := by
    intro p q hp
    have he := congrArg (fun x : BigA ↦ x.2 i) hp
    apply Y.inj
    simpa [e, z] using he
  let u (p : BigA) := L.lift (bparam f (Iio i) p, p.2 i)
  have hu : Rich u := Rich.comp (show Rich L.lift from L.dense)
    (bappend_rich (bparam f (Iio i)) h.dense i (fun x ↦ Subtype.ext (ind i x)))
  have hu' (p : BigA) : z (u p) = f i p := by
    rw [eq]
    have hp : bparam f (Iio i) (bcut (Iio i) p) = bparam f (Iio i) p :=
      Subtype.ext (ind i p)
    unfold bgenerate
    rw [dite_eq_left (show ConnectedSpace ↥(closure (range (bprior f i))) ∧
        LocallyConnectedSpace ↥(closure (range (bprior f i))) from ⟨h.conn, h.loc⟩)]
    change z (u p) = z (L.lift (bparam f (Iio i) (bcut (Iio i) p), p.2 i))
    rw [hp]
  have he (p : BigA) : e (u p) = (bparam f (Iic i) p).val := by
    have hold : old (u p) = bparam f (Iio i) p := L.proj _
    unfold e
    rw [hold, hu']
    refine Prod.ext rfl (funext fun j ↦ ?_)
    rcases lt_trichotomy j i with hj | rfl | hj
    · simp only [bparam, bcut, mem_Iio, Function.update_of_ne hj.ne, hj, ↓reduceIte, mem_Iic, hj.le]
    · simp only [bparam, bcut, mem_Iio, update_self, mem_Iic, Std.le_refl, ↓reduceIte]
    · simp only [bparam, bcut, mem_Iio, Function.update_of_ne hj.ne', hj.not_gt, ↓reduceIte,
        mem_Iic, hj.not_ge]
  obtain ⟨H, hH, hd⟩ := brealise f hc hi hu he
  have key (y : Y) : bcut (Iio i) (H y).val = (old y).val := by
    rw [hH]
    conv_rhs => rw [← bfixed f (old y)]
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases hj : j = i
    · subst j; simp only [bcut, mem_Iio, lt_self_iff_false, ↓reduceIte]
    · simp only [bcut, mem_Iio, ne_eq, hj, not_false_eq_true, update_of_ne, e]
  have key' (p : BK f (Iic i)) : bcut (Iio i) p.val = (old (H.symm p)).val := by
    simpa only [Homeomorph.apply_symm_apply] using key (H.symm p)
  refine ⟨⟨H.surjective.connectedSpace H.continuous, H.symm.isOpenEmbedding.locallyConnectedSpace,
    ?_, hd⟩, ?_, ?_⟩
  · intro j hj x
    rcases lt_or_eq_of_le (show j ≤ i from hj (mem_Iic.mpr le_rfl)) with lt | rfl
    · have sub : Iic j ⊆ Iio i := Iic_subset_Iio.mpr lt
      let T := brestrict f sub ⁻¹' {x}
      have ht : IsPreconnected T := h.mono j sub x
      have hc' := isPreconnected_preimage_of_connectedFibers b.f.continuous.isClosedMap
        b.mono ht (by rw [range_eq_univ.mpr b.onto]; exact subset_univ _)
      have heq : brestrict f hj ⁻¹' {x} = H.symm ⁻¹' (old ⁻¹' T) := by
        ext p
        change brestrict f hj p = x ↔ brestrict f sub (old (H.symm p)) = x
        have ha : brestrict f hj p = brestrict f sub (old (H.symm p)) :=
          Subtype.ext ((bcut_bcut sub _).symm.trans (congrArg (bcut (Iic j)) (key' p)))
        rw [ha]
      rw [heq]
      exact H.symm.isInducing.isPreconnected_image.mp (by
        rw [image_preimage_eq _ H.symm.surjective]; exact hc')
    · have heq : brestrict f hj ⁻¹' {x} = {x} := by
        ext p
        rw [mem_preimage, show brestrict f hj p = p from Subtype.ext (bfixed f p)]
      rw [heq]
      exact isPreconnected_singleton
  · intro v p hv
    filter_upwards [b.kill _ _ ((H.symm.continuous.tendsto p).comp hv)] with n hn
    rw [key', key']
    exact congrArg (fun x : BK f (Iio i) ↦ x.val) hn
  · intro v hv
    have hinj : Function.Injective (fun n ↦ b.f (H.symm (v n))) := by
      intro n m he
      apply hv
      simp only [key']
      exact congrArg (fun x : BK f (Iio i) ↦ x.val) he
    obtain ⟨k, hk, hc⟩ := b.colour (H.symm ∘ v) hinj
    refine ⟨k, hk, fun S ↦ ?_⟩
    obtain ⟨g, hg⟩ := hc S
    exact ⟨g.comp H.symm.toContinuousMap, hg⟩

/-- Full transfinite construction of the large gated continuum. -/
theorem ballStages :
    ∃ f : BigRule, BGood f univ ∧ ∀ i, BStops f i ∧ BColours f i := by
  obtain ⟨g, ind, eq⟩ := brecursion
  have h (i : OmegaOne) : BGood g (Iic i) ∧ BStops g i ∧ BColours g i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine bsuccessor g i ?_ ind (eq i)
      rcases (Iio i).eq_empty_or_nonempty with e | he
      · rw [e]; exact bemptyGood g
      · let : Nonempty (Iio i) := he.to_subtype
        exact blimitGood g (fun _ _ e hl ↦ lt_of_le_of_lt e hl) fun j hj ↦ (ih j hj).1
  exact ⟨g, blimitGood g (fun _ _ _ _ ↦ trivial) (fun i _ ↦ (h i).1), fun i ↦ (h i).2⟩

end Iteration

/-! ### 3. `GatedBig.Space` (Row 2086) -/

/-- The chosen rule for the large gated continuum. -/
def rules : BigRule := ballStages.choose

/-- The large gated continuum of cardinality `> 2^𝔠`. -/
abbrev Space : Type := BK rules univ

instance instConnectedSpace : ConnectedSpace Space := ballStages.choose_spec.1.conn
instance instLocallyConnectedSpace : LocallyConnectedSpace Space := ballStages.choose_spec.1.loc
instance instNonempty : Nonempty Space := ⟨bparam rules univ 0⟩

/-- Initial `BigBlock` embedding into `Space`. -/
def start (x : BigBlock) : Space := bparam rules univ (x, 0)

theorem start_injective : Function.Injective start :=
  fun _ _ h ↦ congrArg (fun p : Space ↦ p.val.1) h

instance instNontrivial : Nontrivial Space := start_injective.nontrivial

/-- `#Space > 2 ^ 𝔠` because `BigBlock = Set ℝ → I` embeds injectively. -/
theorem not_card_le_two_to_c : ¬(#Space ≤ 2 ^ 𝔠) := by
  intro hle
  have hblk : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) ≤ #BigBlock := by
    have h2 : (2 : Cardinal.{0}) ≤ #I := by
      have : #I = 𝔠 := by rw [mk_unitInterval]
      rw [this]
      exact (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀).trans aleph0_le_continuum
    rw [← power_def, mk_bigIdx]
    exact power_le_power_right h2
  have hcontra : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    hblk.trans ((mk_le_of_injective start_injective).trans hle)
  exact (cantor ((2 : Cardinal.{0}) ^ 𝔠)).not_ge hcontra

instance instInfinite : Infinite Space := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have hle : #Space ≤ 2 ^ 𝔠 :=
    (Cardinal.lt_aleph0_of_finite Space).le.trans two_to_c_ge_aleph0'
  exact not_card_le_two_to_c hle

/-- Every finite power of `Space` satisfies the countable chain condition. -/
theorem ccc_pow (n : ℕ) :
    ∀ S : Set (Set (Fin n → Space)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  let g : (Fin n → BigA) → (Fin n → Space) := fun x k ↦ bparam rules univ (x k)
  have hg_rich : Rich g := by
    rintro U hUo ⟨y, hyU⟩
    obtain ⟨J, W, hW, hJW⟩ := isOpen_pi_iff.1 hUo y hyU
    have hpick : ∀ k : Fin n, ∃ p : BigA, p ∈ interior (bparam rules univ ⁻¹'
        (if k ∈ J then W k else univ)) := by
      intro k
      by_cases hk : k ∈ J
      · simp only [hk, ite_true]
        exact ballStages.choose_spec.1.dense (W k) (hW k hk).1 ⟨y k, (hW k hk).2⟩
      · simp only [hk, ite_false, preimage_univ, interior_univ]
        exact ⟨0, trivial⟩
    choose p hp using hpick
    refine ⟨p, mem_interior_iff_mem_nhds.2 ?_⟩
    let O : Set (Fin n → BigA) :=
      {x | ∀ k : Fin n, x k ∈ interior (bparam rules univ ⁻¹' (if k ∈ J then W k else univ))}
    have hOo : IsOpen O := by
      have : O = ⋂ k : Fin n, (fun x : Fin n → BigA ↦ x k) ⁻¹'
          interior (bparam rules univ ⁻¹' (if k ∈ J then W k else univ)) := by
        ext x; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, O]
      rw [this]
      exact isOpen_iInter_of_finite fun k ↦ isOpen_interior.preimage (continuous_apply k)
    exact Filter.mem_of_superset (hOo.mem_nhds hp) fun x hx ↦ hJW fun k hk ↦ by
      have hxk : x k ∈ bparam rules univ ⁻¹' (if k ∈ J then W k else univ) :=
        interior_subset (hx k)
      have hkJ : k ∈ J := Finset.mem_coe.1 hk
      simpa only [hkJ, ↓reduceIte, mem_preimage, g] using hxk
  let h : S → Set (Fin n → BigA) := fun s ↦ interior (g ⁻¹' s.val)
  have hh_open : ∀ u ∈ range h, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_interior, hg_rich s.val (hSo s.val s.property).1 (hSo s.val s.property).2⟩
  have hh_inj : Function.Injective h := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx⟩ := hg_rich s₁.val (hSo s₁.val s₁.property).1 (hSo s₁.val s₁.property).2
    have hx1 : x ∈ g ⁻¹' s₁.val := interior_subset hx
    have hx2 : x ∈ g ⁻¹' s₂.val := interior_subset (show x ∈ h s₂ from heq ▸ hx)
    exact disjoint_left.mp (hSd s₁.property s₂.property hne) hx1 hx2
  have hh_disj : (range h).PairwiseDisjoint id := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg h e)
    change Disjoint (h s₁) (h s₂)
    rw [Set.disjoint_left]
    intro x hx1 hx2
    have hg1 : x ∈ g ⁻¹' s₁.val := interior_subset hx1
    have hg2 : x ∈ g ⁻¹' s₂.val := interior_subset hx2
    exact disjoint_left.mp (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)) hg1 hg2
  have hrc : (range h).Countable := ccc_pow_BigA n (range h) hh_open hh_disj
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective h hh_inj).symm
  exact countable_coe_iff.1 hSc

/-- `Space` satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  let e : (Fin 1 → Space) ≃ₜ Space := Homeomorph.funUnique (Fin 1) Space
  let g : S → Set (Fin 1 → Space) := fun s ↦ e ⁻¹' s.val
  have hg_inj : Function.Injective g := fun s₁ s₂ heq ↦ Subtype.ext <| by
    ext x; have := Set.ext_iff.1 heq (e.symm x); simpa only [mem_preimage,
        Homeomorph.apply_symm_apply, g] using this
  have hrc := ccc_pow 1 (range g)
    (by
      rintro _ ⟨s, rfl⟩
      obtain ⟨ho, ⟨x, hx⟩⟩ := hSo s.val s.property
      exact ⟨ho.preimage e.continuous, ⟨e.symm x, by simpa [g] using hx⟩⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun eq ↦ hne (congrArg g eq)
      exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).preimage e)
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

private theorem separate_seq (u : ℕ → Space) :
    ∃ i : OmegaOne, ∀ n m, bcut (Iio i) (u n).val = bcut (Iio i) (u m).val → u n = u m := by
  classical
  have chooseCoord (p : ℕ × ℕ) : ∃ j : OmegaOne,
      ((u p.1).val.2 j = (u p.2).val.2 j → (u p.1).val.2 = (u p.2).val.2) := by
    by_cases h : (u p.1).val.2 = (u p.2).val.2
    · exact ⟨Classical.arbitrary _, fun _ ↦ h⟩
    · obtain ⟨j, hj⟩ := Function.ne_iff.mp h
      exact ⟨j, fun e ↦ (hj e).elim⟩
  choose j hj using chooseCoord
  obtain ⟨k, hk⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  obtain ⟨i, hi⟩ := exists_gt k
  refine ⟨i, fun n m h ↦ ?_⟩
  have h1 := congrArg (fun x : BigA ↦ x.1) h
  refine Subtype.ext (Prod.ext h1 (hj (n, m) ?_))
  have hl : j (n, m) < i := lt_of_le_of_lt (hk (mem_range_self _)) hi
  simpa only [bcut, mem_Iio, hl, ↓reduceIte] using congrArg (fun p : BigA ↦ p.2 (j (n, m))) h

private def bproject (i : OmegaOne) : C(Space, BK rules (Iic i)) :=
  brestrict rules (subset_univ _)

private theorem bprev (i : OmegaOne) (p : Space) :
    bcut (Iio i) (bproject i p).val = bcut (Iio i) p.val :=
  bcut_bcut Iio_subset_Iic_self _

instance instSequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space where
  eventually_eq_of_tendsto u x h := by
    obtain ⟨i, hi⟩ := separate_seq (fun n ↦ if n = 0 then x else u (n - 1))
    filter_upwards [(ballStages.choose_spec.2 i).1 _ _ (((bproject i).continuous.tendsto x).comp h)]
      with n hn
    have he : bcut (Iio i) (u n).val = bcut (Iio i) x.val := by
      simpa only [Function.comp_apply, bprev] using hn
    simpa using hi (n + 1) 0 (by simpa using he)

/-- Every infinite closed subset of `Space` contains a copy of `βℕ`. -/
theorem closed_beta (F : Set Space) (hc : IsClosed F) (hi : F.Infinite) : ContainsBetaNat F := by
  refine closed_containsBetaNat_of_colourings ?_ F hc hi
  intro u hu
  obtain ⟨i, h⟩ := separate_seq u
  have hinj : Function.Injective (fun n ↦ bcut (Iio i) (bproject i (u n)).val) := by
    intro n m he
    exact hu (h n m (by simpa only [bprev] using he))
  obtain ⟨k, hk, hc'⟩ := (ballStages.choose_spec.2 i).2 (bproject i ∘ u) hinj
  refine ⟨k, hk, fun S ↦ ?_⟩
  obtain ⟨g, hg⟩ := hc' S
  exact ⟨g.comp (bproject i), hg⟩

/-- `Space` contains a copy of `βℕ`. -/
theorem beta : ContainsBetaNat Space := by
  have hi : (univ : Set Space).Infinite :=
    isPreconnected_univ.infinite_of_nontrivial nontrivial_univ
  obtain ⟨u, hu⟩ := (closed_beta _ isClosed_univ hi).out
  exact ⟨⟨_, IsEmbedding.subtypeVal.comp hu⟩⟩

/-! ### 4. Derived spaces: `ColimitSpace`, `ChainSpace`, `HairyColimitSpace`, `ChainHairySpace` -/

/-- Basepoint in `Space`. -/
def basePt : Space := Classical.arbitrary Space

/-- A second distinct point in `Space`. -/
def otherPt : Space := (exists_ne basePt).choose

theorem basePt_ne_otherPt : basePt ≠ otherPt :=
  (exists_ne basePt).choose_spec.symm

private theorem not_isOpen_singleton_basePt : ¬IsOpen ({basePt} : Set Space) := by
  intro ho
  rcases isClopen_iff.1 ⟨isClosed_singleton, ho⟩ with h0 | huniv
  · exact (singleton_nonempty basePt).ne_empty h0
  · exact basePt_ne_otherPt (mem_singleton_iff.1 (huniv ▸ mem_univ otherPt)).symm

/-- Colimit power `varinjlim_n Space^n` (Row 882). -/
abbrev ColimitSpace : Type := ColimitPower.Space Space basePt

theorem colimitSpace_t2 : T2Space ColimitSpace := inferInstance
theorem colimitSpace_normal : NormalSpace ColimitSpace := ColimitPower.normalSpace basePt
theorem colimitSpace_sigmaCompact : SigmaCompactSpace ColimitSpace := inferInstance
theorem colimitSpace_not_compact : ¬CompactSpace ColimitSpace :=
  ColimitPower.not_compactSpace not_isOpen_singleton_basePt
theorem colimitSpace_meagre : IsMeagre (Set.univ : Set ColimitSpace) :=
  ColimitPower.isMeagre not_isOpen_singleton_basePt
theorem colimitSpace_not_secondCategory : ¬¬IsMeagre (Set.univ : Set ColimitSpace) :=
  fun h ↦ h colimitSpace_meagre
theorem colimitSpace_connected : ConnectedSpace ColimitSpace :=
  ColimitPower.connectedSpace basePt
theorem colimitSpace_locallyConnected : LocallyConnectedSpace ColimitSpace :=
  ColimitPower.locallyConnectedSpace basePt
theorem colimitSpace_seqDiscrete : SequentiallyDiscreteSpace ColimitSpace :=
  ColimitPower.sequentiallyDiscrete basePt
theorem colimitSpace_beta : ContainsBetaNat ColimitSpace :=
  ColimitPower.containsBetaNat basePt beta

theorem colimitSpace_ccc :
    ∀ S : Set (Set ColimitSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  have hcov : S = ⋃ n : ℕ, {s ∈ S | (ColimitPower.embed basePt n ⁻¹' s).Nonempty} := by
    ext s
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hs
      obtain ⟨_, ⟨x, hxs⟩⟩ := hSo s hs
      obtain ⟨N, hN⟩ := x.eventually_eq
      obtain ⟨y, hy⟩ := ColimitPower.mem_stage_iff.2 hN
      exact ⟨N, hs, y, by simpa [hy] using hxs⟩
    · rintro ⟨_, hs, _⟩; exact hs
  rw [hcov]
  refine countable_iUnion fun n ↦ ?_
  let Sn : Set (Set ColimitSpace) := {s ∈ S | (ColimitPower.embed basePt n ⁻¹' s).Nonempty}
  let g : Sn → Set (Fin n → Space) := fun s ↦ ColimitPower.embed basePt n ⁻¹' s.val
  have hg_inj : Function.Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨y, hy⟩ := s₁.property.2
    have hy2 : y ∈ g s₂ := heq ▸ hy
    exact disjoint_left.mp (hSd s₁.property.1 s₂.property.1 hne) hy hy2
  have hrc : (range g).Countable := ccc_pow n (range g)
    (by
      rintro _ ⟨s, rfl⟩
      exact ⟨(hSo s.val s.property.1).1.preimage (ColimitPower.continuous_embed basePt n),
        s.property.2⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg g e)
      exact (hSd s₁.property.1 s₂.property.1 (Subtype.coe_ne_coe.2 hsne)).preimage _)
  have hSn : Countable Sn :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSn

theorem colimitSpace_not_card_le_two_to_c : ¬(#ColimitSpace ≤ 2 ^ 𝔠) := by
  rw [ColimitPower.card_eq basePt]
  exact not_card_le_two_to_c

/-- Countable chain of `GatedBig.Space` (Row 890). -/
abbrev ChainSpace : Type := CompactChain.Space basePt_ne_otherPt

theorem chainSpace_t2 : T2Space ChainSpace := inferInstance
theorem chainSpace_sigmaCompact : SigmaCompactSpace ChainSpace := inferInstance
theorem chainSpace_locallyCompact : LocallyCompactSpace ChainSpace := inferInstance
theorem chainSpace_not_compact : ¬CompactSpace ChainSpace :=
  CompactChain.not_compactSpace basePt_ne_otherPt
theorem chainSpace_connected : ConnectedSpace ChainSpace :=
  CompactChain.connectedSpace basePt_ne_otherPt
theorem chainSpace_locallyConnected : LocallyConnectedSpace ChainSpace :=
  CompactChain.locallyConnectedSpace basePt_ne_otherPt
theorem chainSpace_seqDiscrete : SequentiallyDiscreteSpace ChainSpace :=
  CompactChain.sequentiallyDiscreteSpace basePt_ne_otherPt
theorem chainSpace_beta : ContainsBetaNat ChainSpace :=
  CompactChain.containsBetaNat basePt_ne_otherPt beta

theorem chainSpace_ccc :
    ∀ S : Set (Set ChainSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  have hcov : S = ⋃ n : ℕ, {s ∈ S | (CompactChain.link basePt_ne_otherPt n ⁻¹' s).Nonempty} := by
    ext s
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hs
      obtain ⟨_, ⟨z, hzs⟩⟩ := hSo s hs
      obtain ⟨⟨n, x⟩, rfl⟩ := CompactChain.mkQ_surjective basePt_ne_otherPt z
      exact ⟨n, hs, x, hzs⟩
    · rintro ⟨_, hs, _⟩; exact hs
  rw [hcov]
  refine countable_iUnion fun n ↦ ?_
  let Sn : Set (Set ChainSpace) :=
    {s ∈ S | (CompactChain.link basePt_ne_otherPt n ⁻¹' s).Nonempty}
  let g : Sn → Set Space := fun s ↦ CompactChain.link basePt_ne_otherPt n ⁻¹' s.val
  have hg_inj : Function.Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx⟩ := s₁.property.2
    have hx2 : x ∈ g s₂ := heq ▸ hx
    exact disjoint_left.mp (hSd s₁.property.1 s₂.property.1 hne) hx hx2
  have hrc : (range g).Countable := ccc (range g)
    (by
      rintro _ ⟨s, rfl⟩
      exact ⟨(hSo s.val s.property.1).1.preimage (CompactChain.continuous_link basePt_ne_otherPt n),
        s.property.2⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg g e)
      exact (hSd s₁.property.1 s₂.property.1 (Subtype.coe_ne_coe.2 hsne)).preimage _)
  have hSn : Countable Sn :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSn

theorem chainSpace_not_card_le_two_to_c : ¬(#ChainSpace ≤ 2 ^ 𝔠) := by
  rw [CompactChain.card_eq basePt_ne_otherPt]
  exact not_card_le_two_to_c

/-- Iterated hairy colimit of `GatedBig.Space` (Row 699). -/
abbrev HairyColimitSpace : Type := HairyColimit.Space Space Space basePt

theorem hairyColimit_t2 : T2Space HairyColimitSpace := inferInstance
theorem hairyColimit_normal : NormalSpace HairyColimitSpace := HairyColimit.normalSpace basePt
theorem hairyColimit_sigmaCompact : SigmaCompactSpace HairyColimitSpace := inferInstance
theorem hairyColimit_not_compact : ¬CompactSpace HairyColimitSpace :=
  HairyColimit.not_compactSpace not_isOpen_singleton_basePt
theorem hairyColimit_meagre : IsMeagre (Set.univ : Set HairyColimitSpace) :=
  HairyColimit.isMeagre not_isOpen_singleton_basePt
theorem hairyColimit_not_secondCategory : ¬¬IsMeagre (Set.univ : Set HairyColimitSpace) :=
  fun h ↦ h hairyColimit_meagre
theorem hairyColimit_not_ccc :
    ¬∀ S : Set (Set HairyColimitSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hunc : ¬Countable Space := by
    intro hcnt
    have hle : #Space ≤ 2 ^ 𝔠 := Cardinal.mk_le_aleph0.trans two_to_c_ge_aleph0'
    exact not_card_le_two_to_c hle
  exact HairyColimit.not_ccc hunc
theorem hairyColimit_connected : ConnectedSpace HairyColimitSpace :=
  HairyColimit.connectedSpace basePt
theorem hairyColimit_locallyConnected : LocallyConnectedSpace HairyColimitSpace :=
  HairyColimit.locallyConnectedSpace basePt
theorem hairyColimit_seqDiscrete : SequentiallyDiscreteSpace HairyColimitSpace :=
  HairyColimit.sequentiallyDiscreteSpace basePt
theorem hairyColimit_beta : ContainsBetaNat HairyColimitSpace := by
  obtain ⟨e, he⟩ := beta.out
  exact ⟨HairyColimit.embedBase basePt ∘ e,
    (HairyColimit.isClosedEmbedding_embedBase basePt).isEmbedding.comp he⟩
theorem hairyColimit_not_card_le_two_to_c : ¬(#HairyColimitSpace ≤ 2 ^ 𝔠) := fun hle ↦
  not_card_le_two_to_c ((Cardinal.mk_le_of_injective
    (HairyColimit.isClosedEmbedding_embedBase basePt).injective).trans hle)

/-- Compact hairy space on `GatedBig.Space`. -/
abbrev HairyBigCompact : Type := HairyColimit.Hairy Space Space basePt

/-- First gluing point on the base section of `HairyBigCompact`. -/
def hbcPt0 : HairyBigCompact := ⟨basePt, basePt⟩

/-- Second gluing point on the base section of `HairyBigCompact`. -/
def hbcPt1 : HairyBigCompact := ⟨otherPt, basePt⟩

theorem hbcPt0_ne_hbcPt1 : hbcPt0 ≠ hbcPt1 := fun h ↦
  basePt_ne_otherPt (congrArg HairyColimit.Hairy.fst h)

/-- Countable chain of `HairyBigCompact` (Row 707). -/
abbrev ChainHairySpace : Type := CompactChain.Space hbcPt0_ne_hbcPt1

theorem chainHairy_t2 : T2Space ChainHairySpace := inferInstance
theorem chainHairy_sigmaCompact : SigmaCompactSpace ChainHairySpace := inferInstance
theorem chainHairy_locallyCompact : LocallyCompactSpace ChainHairySpace := inferInstance
theorem chainHairy_not_compact : ¬CompactSpace ChainHairySpace :=
  CompactChain.not_compactSpace hbcPt0_ne_hbcPt1

theorem chainHairy_not_ccc :
    ¬∀ S : Set (Set ChainHairySpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hnc : ¬∀ S : Set (Set HairyBigCompact), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
    intro hccc
    let fam (y : Space) : Set HairyBigCompact :=
      HairyColimit.hairySlice basePt y ({basePt}ᶜ)
    have hopen : ∀ y, IsOpen (fam y) := fun y ↦
      HairyColimit.isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
    have hne : ∀ y, (fam y).Nonempty := fun y ↦ ⟨⟨y, otherPt⟩, rfl, basePt_ne_otherPt.symm⟩
    have hdisj : ∀ y₁ y₂, y₁ ≠ y₂ → Disjoint (fam y₁) (fam y₂) := fun y₁ y₂ hne' ↦ by
      rw [Set.disjoint_left]
      intro p h1 h2
      exact hne' (h1.1.symm.trans h2.1)
    have hinj : Function.Injective fam := fun y₁ y₂ h ↦ by
      by_contra hne'
      obtain ⟨p, hp⟩ := hne y₁
      exact disjoint_left.mp (hdisj y₁ y₂ hne') hp (h ▸ hp)
    have hcnt := hccc (range fam)
      (by rintro _ ⟨y, rfl⟩; exact ⟨hopen y, hne y⟩)
      (by rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne'; exact hdisj y₁ y₂ fun h ↦ hne' (congrArg fam h))
    have hScnt : Countable Space :=
      (countable_coe_iff.2 hcnt).of_equiv _ (Equiv.ofInjective fam hinj).symm
    have hle : #Space ≤ 2 ^ 𝔠 := Cardinal.mk_le_aleph0.trans two_to_c_ge_aleph0'
    exact not_card_le_two_to_c hle
  exact CompactChain.not_ccc hbcPt0_ne_hbcPt1 hnc

theorem chainHairy_connected : ConnectedSpace ChainHairySpace := by
  have : ConnectedSpace HairyBigCompact := HairyColimit.hairy_connected basePt
  exact CompactChain.connectedSpace hbcPt0_ne_hbcPt1

theorem chainHairy_locallyConnected : LocallyConnectedSpace ChainHairySpace := by
  have : LocallyConnectedSpace HairyBigCompact := HairyColimit.hairy_locallyConnected basePt
  exact CompactChain.locallyConnectedSpace hbcPt0_ne_hbcPt1

theorem chainHairy_seqDiscrete : SequentiallyDiscreteSpace ChainHairySpace := by
  have : SequentiallyDiscreteSpace HairyBigCompact :=
    HairyColimit.hairy_sequentiallyDiscrete basePt
  exact CompactChain.sequentiallyDiscreteSpace hbcPt0_ne_hbcPt1

theorem chainHairy_beta : ContainsBetaNat ChainHairySpace := by
  obtain ⟨e, he⟩ := beta.out
  have h1 : ContainsBetaNat HairyBigCompact :=
    ⟨HairyColimit.hairyBase basePt ∘ e,
      (HairyColimit.isEmbedding_hairyBase basePt).comp he⟩
  exact CompactChain.containsBetaNat hbcPt0_ne_hbcPt1 h1

theorem chainHairy_not_card_le_two_to_c : ¬(#ChainHairySpace ≤ 2 ^ 𝔠) := fun hle ↦
  not_card_le_two_to_c ((Cardinal.mk_le_of_injective
    ((CompactChain.link_injective hbcPt0_ne_hbcPt1 0).comp
      (HairyColimit.isEmbedding_hairyBase basePt).injective)).trans hle)

end TopologyByExample.GatedBig
