/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer033
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer034`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0201/Construction.lean
section _Consolidated_001

/-!
# The construction when `𝔡 ≤ 𝔞`

Well-order the trees on `ℕ` in type `𝔠`. By recursion along this order, at the stage of a tree
`T` that is positive for the family built so far, choose a branch of `T` with positive range and
add countably many new members inside that range. Every family built before a stage is good and
has fewer than `𝔠` members. The resulting family is almost disjoint; every positive tree has a
branch whose range contains infinitely many members, hence is positive; and applying this to the
tree of finite sequences from an infinite set almost disjoint from every member shows that the
family is maximal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Ordinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

section Construction

variable {S : Ordinal.{0} → Set ℕ}

/-- One stage: a branch of a positive tree and countably many new members inside its range. -/
theorem exists_stage (hS : OmegaSplitting S)
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber)
    {G : Set (Set ℕ × Code)} (hG : GoodFam S G) (hsm : SmallFam G) {T : Set (List ℕ)}
    (hT : IsTree T) (hpos : ∀ s ∈ T, ¬ InIdeal (fam G) (succSet T s)) :
    ∃ k : ℕ → Set ℕ × Code, GoodFam S (G ∪ range k) ∧ Function.Injective (fun n => (k n).1) ∧
      ∃ f, IsBranch T f ∧ ∀ n, (k n).1 ⊆ range f := by
  obtain ⟨f, hf, hfpos⟩ := exists_positive_branch hS hda hG hsm hT hpos
  obtain ⟨k, hk1, hk2, hk3⟩ := exists_plant hS hda hG hsm hfpos
  exact ⟨k, hk1, hk2, f, hf, hk3⟩

variable (S) in
/-- The condition under which the stage of `T` acts on the family `B`. -/
def StageCond (B : Set (Set ℕ × Code)) (T : Set (List ℕ)) : Prop :=
  GoodFam S B ∧ SmallFam B ∧ IsTree T ∧ ∀ s ∈ T, ¬ InIdeal (fam B) (succSet T s)

open Classical in
variable (S) in
/-- The new pairs added at the stage of `T` to the family `B`. -/
noncomputable def stageFn (hS : OmegaSplitting S)
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber)
    (B : Set (Set ℕ × Code)) (T : Set (List ℕ)) : Option (ℕ → Set ℕ × Code) :=
  if h : StageCond S B T then
    some (Classical.choose (exists_stage hS hda h.1 h.2.1 h.2.2.1 h.2.2.2))
  else none

theorem stageFn_spec {hS : OmegaSplitting S}
    {hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber}
    {B : Set (Set ℕ × Code)} {T : Set (List ℕ)} {k : ℕ → Set ℕ × Code}
    (h : stageFn S hS hda B T = some k) :
    GoodFam S (B ∪ range k) ∧ Function.Injective (fun n => (k n).1) ∧
      ∃ f, IsBranch T f ∧ ∀ n, (k n).1 ⊆ range f := by
  unfold stageFn at h
  split_ifs at h with hc
  · cases h
    exact Classical.choose_spec (exists_stage hS hda hc.1 hc.2.1 hc.2.2.1 hc.2.2.2)

theorem stageFn_isSome {hS : OmegaSplitting S}
    {hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber}
    {B : Set (Set ℕ × Code)} {T : Set (List ℕ)} (h : StageCond S B T) :
    ∃ k, stageFn S hS hda B T = some k := by
  unfold stageFn
  simp [h]

/-- The tree of finite sequences with entries in `X`. -/
def seqTree (X : Set ℕ) : Set (List ℕ) := {l | ∀ x ∈ l, x ∈ X}

theorem seqTree_isTree (X : Set ℕ) : IsTree (seqTree X) :=
  ⟨fun _ h => absurd h List.not_mem_nil, fun _ _ h x hx => h x (List.mem_append_left _ hx)⟩

theorem subset_succSet_seqTree {X : Set ℕ} {s : List ℕ} (hs : s ∈ seqTree X) :
    X ⊆ succSet (seqTree X) s := by
  intro k hk x hx
  rcases List.mem_append.1 hx with h | h
  · exact hs x h
  · rw [List.mem_singleton.1 h]; exact hk

theorem range_subset_of_isBranch_seqTree {X : Set ℕ} {f : ℕ → ℕ} (hf : IsBranch (seqTree X) f) :
    range f ⊆ X := by
  rintro _ ⟨n, rfl⟩
  exact hf (n + 1) (f n) (by rw [pre_succ]; simp)

/-- **The case `𝔡 ≤ 𝔞`.** There is a `⁺`-Ramsey MAD family. -/
theorem exists_mad_plusRamsey_of_le
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber) :
    ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  classical
  obtain ⟨S, hS⟩ := exists_omega_splitting
  obtain ⟨r, hwo, hr⟩ := Cardinal.exists_ord_eq (Set (List ℕ))
  have hmkTr : #(Set (List ℕ)) = 𝔠 := by
    rw [mk_set, mk_list_eq_aleph0, two_power_aleph0]
  have hseg : ∀ x, #{y // r y x} < 𝔠 := fun x => by
    rw [← Ordinal.card_typein, ← hmkTr]
    exact Cardinal.card_typein_lt x hr
  have hwf : WellFounded r := hwo.wf
  let N : Set (List ℕ) → Option (ℕ → Set ℕ × Code) := hwf.fix fun x IH =>
    stageFn S hS hda {q | ∃ y, ∃ h : r y x, ∃ k, IH y h = some k ∧ q ∈ range k} x
  let newSet : Set (List ℕ) → Set (Set ℕ × Code) := fun y =>
    {q | ∃ k, N y = some k ∧ q ∈ range k}
  let Bef : Set (List ℕ) → Set (Set ℕ × Code) := fun x =>
    {q | ∃ y, ∃ _ : r y x, ∃ k, N y = some k ∧ q ∈ range k}
  have hN : ∀ x, N x = stageFn S hS hda (Bef x) x := fun x => hwf.fix_eq _ x
  have hnew : ∀ y k, N y = some k → newSet y = range k := by
    intro y k hk
    ext q
    constructor
    · rintro ⟨k', hk', hq⟩
      rw [hk] at hk'
      cases hk'
      exact hq
    · exact fun hq => ⟨k, hk, hq⟩
  -- the families before each stage are small
  have hsmall : ∀ x, SmallFam (Bef x) := by
    intro x
    let d : Set ℕ × Code := (∅, (0, fun _ => false))
    refine ⟨{y // r y x} × ℕ, fun p => (N p.1.val).elim d fun k => k p.2, ?_, ?_⟩
    · rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
      exact mul_lt_of_lt aleph0_lt_continuum.le (hseg x) aleph0_lt_continuum
    · rintro q ⟨y, hy, k, hk, n, rfl⟩
      exact ⟨(⟨y, hy⟩, n), by simp [hk]⟩
  -- two new members lie in a common family `Bef z ∪ newSet z`
  have hpair : ∀ y y', ∀ q ∈ newSet y, ∀ q' ∈ newSet y', ∃ z, q ∈ Bef z ∪ newSet z ∧
      q' ∈ Bef z ∪ newSet z ∧ (z = y ∨ z = y') := by
    intro y y' q hq q' hq'
    rcases trichotomous_of r y y' with h | rfl | h
    · exact ⟨y', Or.inl ⟨y, h, hq⟩, Or.inr hq', Or.inr rfl⟩
    · exact ⟨y, Or.inr hq, Or.inr hq', Or.inl rfl⟩
    · exact ⟨y, Or.inr hq, Or.inl ⟨y', h, hq'⟩, Or.inl rfl⟩
  have hgood : ∀ x, GoodFam S (Bef x) ∧ GoodFam S (Bef x ∪ newSet x) := by
    intro x
    refine WellFounded.induction hwf
      (C := fun x => GoodFam S (Bef x) ∧ GoodFam S (Bef x ∪ newSet x)) x fun x ih => ?_
    have hB : GoodFam S (Bef x) := GoodFam.of_pairs fun q hq q' hq' => by
      obtain ⟨y, hy, hqy⟩ := hq
      obtain ⟨y', hy', hqy'⟩ := hq'
      obtain ⟨z, h1, h2, hz⟩ := hpair y y' q hqy q' hqy'
      have hzx : r z x := by rcases hz with rfl | rfl <;> assumption
      exact ⟨_, (ih z hzx).2, h1, h2⟩
    refine ⟨hB, ?_⟩
    cases hNx : N x with
    | none =>
      have : newSet x = ∅ := by
        ext q
        simp only [newSet, hNx, mem_ofPred_eq, reduceCtorEq, false_and, exists_false,
          mem_empty_iff_false]
      rw [this, union_empty]
      exact hB
    | some k =>
      rw [hnew x k hNx]
      exact (stageFn_spec ((hN x).symm.trans hNx)).1
  -- the final family
  let Tot : Set (Set ℕ × Code) := {q | ∃ y, q ∈ newSet y}
  have hTot : GoodFam S Tot := GoodFam.of_pairs fun q hq q' hq' => by
    obtain ⟨y, hqy⟩ := hq
    obtain ⟨y', hqy'⟩ := hq'
    obtain ⟨z, h1, h2, -⟩ := hpair y y' q hqy q' hqy'
    exact ⟨_, (hgood z).2, h1, h2⟩
  set 𝒜 := fam Tot with h𝒜
  have had : PairwiseAD 𝒜 := hTot.pairwiseAD
  have hmem : ∀ A ∈ 𝒜, A.Infinite := by
    rintro _ ⟨q, hq, rfl⟩
    exact hTot.inf q hq
  have hBefTot : ∀ x, Bef x ⊆ Tot := fun x q ⟨y, _, h⟩ => ⟨y, h⟩
  have hrange : ∀ y k, N y = some k → Function.Injective (fun n => (k n).1) ∧
      ∀ n, (k n).1 ∈ 𝒜 := fun y k hk =>
    ⟨(stageFn_spec ((hN y).symm.trans hk)).2.1, fun n => ⟨k n, ⟨y, k, hk, n, rfl⟩, rfl⟩⟩
  -- the stage of a positive tree
  have hkey : ∀ T, IsTree T → (∀ s ∈ T, ¬ InIdeal 𝒜 (succSet T s)) →
      ∃ (k : ℕ → Set ℕ × Code) (f : ℕ → ℕ), IsBranch T f ∧
        Function.Injective (fun n => (k n).1) ∧ ∀ n, (k n).1 ∈ 𝒜 ∧ (k n).1 ⊆ range f := by
    intro T hT hpos
    have hcond : StageCond S (Bef T) T := ⟨(hgood T).1, hsmall T, hT, fun s hs h =>
      hpos s hs (h.mono_family (image_mono (hBefTot T)))⟩
    obtain ⟨k, hk⟩ := stageFn_isSome (hS := hS) (hda := hda) hcond
    have hNT : N T = some k := (hN T).trans hk
    obtain ⟨-, -, f, hf, hsub⟩ := stageFn_spec hk
    exact ⟨k, f, hf, (hrange T k hNT).1, fun n => ⟨(hrange T k hNT).2 n, hsub n⟩⟩
  have hR : PlusRamsey 𝒜 := by
    intro T hT hpos
    obtain ⟨k, f, hf, hinj, hk⟩ := hkey T hT hpos
    refine ⟨f, hf, not_inIdeal_of_seq had hinj (fun n => (hk n).1) fun n => ?_⟩
    rw [inter_eq_right.2 (hk n).2]
    exact hmem _ (hk n).1
  have hmax : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (X ∩ A).Infinite := by
    intro X hX
    by_contra hcon
    push Not at hcon
    have hXpos : ¬ InIdeal 𝒜 X := not_inIdeal_of_ad hX hcon
    obtain ⟨k, f, hf, hinj, hk⟩ := hkey (seqTree X) (seqTree_isTree X) fun s hs h =>
      hXpos (h.mono (subset_succSet_seqTree hs))
    have hsub : (k 0).1 ⊆ X := (hk 0).2.trans (range_subset_of_isBranch_seqTree hf)
    have := hcon _ (hk 0).1
    rw [inter_eq_right.2 hsub] at this
    exact hmem _ (hk 0).1 this
  have hinf : 𝒜.Infinite := by
    by_cases hU : InIdeal 𝒜 univ
    · obtain ⟨F, hF, hfin⟩ := hU
      obtain ⟨A, hA⟩ : F.Nonempty := by
        by_contra h
        rw [Finset.not_nonempty_iff_eq_empty] at h
        subst h
        exact infinite_univ (by simpa using hfin)
      obtain ⟨q, ⟨y, k, hk, n, rfl⟩, -⟩ := hF hA
      obtain ⟨hinj, hk𝒜⟩ := hrange y k hk
      exact (infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; exact hk𝒜 n)
    · obtain ⟨k, f, -, hinj, hk⟩ := hkey (seqTree univ) (seqTree_isTree univ) fun s hs h =>
        hU (h.mono (subset_succSet_seqTree hs))
      exact (infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; exact (hk n).1)
  exact ⟨𝒜, isMADFamily_of hinf hmem had hmax, hR⟩

end Construction

/-- **Guzmán-González.** There is a `⁺`-Ramsey MAD family. -/
theorem exists_mad_plusRamsey : ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  rcases lt_or_ge almostDisjointNumber CardinalCharacteristics.dominatingNumber with h | h
  · exact exists_mad_plusRamsey_of_lt h
  · exact exists_mad_plusRamsey_of_le h

end TopologyByExample.OpenProblems.Solutions.TbeOp0201

end

end _Consolidated_001

-- Source: TbeOp0454.lean
section _Consolidated_002

/-!
# A compact group in which every dense subgroup has uncountable tightness

The subgroup questions formalized here from Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures*, Problems 4.1.4, 9.8.1 and 9.8.2, allow nonabelian groups. We use a
central extension of binary cubes. The square of an element over `(x, y, a)` is the matrix
`x ⊗ y + a Δ`, where `Δ` is the identity matrix.

In a dense subgroup let `A` consist of the matrices over zero with finitely many distinct
rows. It contains every square of an element of the subgroup with `a = 0`. By continuity
its closure contains every rank-one matrix and hence every matrix supported on finitely
many rows. Such truncations converge to the full matrix.

For `a = 1` the square lies outside the closure of any countable subset of `A`. Indeed, two
indices agree on their `x`-bits and on every row label in the countable subset. Those two
rows still agree in the closure, whereas the diagonal term separates them in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

/-- The index set is larger than the set of sequences of naturals. -/
abbrev Index := Set (ℕ → ℕ)

/-- The additive quotient, consisting of two binary vectors and a single bit. -/
abbrev Base := (Index → ZMod 2) × (Index → ZMod 2) × ZMod 2

/-- The central coordinate, a binary matrix viewed as a function of its row index. -/
abbrev Rows := Index → Index → ZMod 2

/-- The underlying product of the extension. -/
@[ext]
structure Cube where
  /-- The two vectors and the bit. -/
  v : Base
  /-- The matrix. -/
  z : Rows

/-- Identity matrix. -/
def diagonal : Rows := by
  classical
  exact fun i j => if i = j then 1 else 0

/-- The bilinear correction to addition of matrices. -/
def twist (v w : Base) : Rows :=
  fun i j => v.1 i * w.2.1 j + v.2.2 * w.2.2 * diagonal i j

/-- There is no correction when the left operand lies over zero. -/
theorem twist_zero_left (v : Base) : twist 0 v = 0 := by
  funext i j
  simp [twist]

instance : Mul Cube := ⟨fun g h => ⟨g.v + h.v, g.z + h.z + twist g.v h.v⟩⟩

instance : One Cube := ⟨⟨0, 0⟩⟩

instance : Inv Cube := ⟨fun g => ⟨g.v, g.z + twist g.v g.v⟩⟩

instance : Group Cube := by
  refine Group.ofLeftAxioms ?_ ?_ ?_
  · intro g h k
    apply Cube.ext
    · exact add_assoc g.v h.v k.v
    · change g.z + h.z + twist g.v h.v + k.z + twist (g.v + h.v) k.v =
        g.z + (h.z + k.z + twist h.v k.v) + twist g.v (h.v + k.v)
      funext i j
      simp only [Pi.add_apply, twist, Prod.fst_add, Prod.snd_add]
      ring
  · intro g
    apply Cube.ext
    · exact zero_add g.v
    · change 0 + g.z + twist 0 g.v = g.z
      rw [zero_add, twist_zero_left, add_zero]
  · intro g
    apply Cube.ext
    · exact ZModModule.add_self g.v
    · change g.z + twist g.v g.v + g.z + twist g.v g.v = 0
      rw [add_assoc, ZModModule.add_self]

/-- Embed a matrix as an element over zero. -/
def central (z : Rows) : Cube := ⟨0, z⟩

private theorem central_mul (z t : Rows) : central z * central t = central (z + t) := by
  change Cube.mk (0 + 0) (z + t + twist 0 0) = Cube.mk 0 (z + t)
  rw [zero_add, twist_zero_left, add_zero]

private theorem central_inv (z : Rows) : (central z)⁻¹ = central z := by
  change Cube.mk 0 (z + twist 0 0) = Cube.mk 0 z
  rw [twist_zero_left, add_zero]

/-- The square depends only on the base coordinate. -/
theorem square (g : Cube) : g * g = central (twist g.v g.v) := by
  change Cube.mk (g.v + g.v) (g.z + g.z + twist g.v g.v) = Cube.mk 0 _
  rw [ZModModule.add_self, ZModModule.add_self, zero_add]

/-- Product coordinates of the extension. -/
def coords : Cube ≃ Base × Rows where
  toFun g := (g.v, g.z)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : TopologicalSpace Cube := TopologicalSpace.induced coords inferInstance

/-- The topology on the extension is the product topology. -/
def coordinates : Cube ≃ₜ Base × Rows := coords.toHomeomorphOfIsInducing ⟨rfl⟩

instance : CompactSpace Cube := coordinates.symm.compactSpace

instance : T2Space Cube := coordinates.symm.t2Space

private theorem continuous_v : Continuous Cube.v := coordinates.continuous.fst

private theorem continuous_z : Continuous Cube.z := coordinates.continuous.snd

private theorem continuous_mk {X : Type} [TopologicalSpace X] {v : X → Base} {z : X → Rows}
    (hv : Continuous v) (hz : Continuous z) : Continuous fun x => Cube.mk (v x) (z x) :=
  coordinates.symm.continuous.comp (hv.prodMk hz)

private theorem continuous_twist {X : Type} [TopologicalSpace X] {v w : X → Base}
    (hv : Continuous v) (hw : Continuous w) : Continuous fun x => twist (v x) (w x) :=
  continuous_pi fun i => continuous_pi fun j =>
    (((continuous_apply i).comp hv.fst).mul ((continuous_apply j).comp hw.snd.fst)).add
      ((hv.snd.snd.mul hw.snd.snd).mul continuous_const)

instance : IsTopologicalGroup Cube where
  continuous_mul := by
    have h := continuous_v.comp (continuous_fst (X := Cube) (Y := Cube))
    have k := continuous_v.comp (continuous_snd (X := Cube) (Y := Cube))
    exact continuous_mk (h.add k)
      (((continuous_z.comp continuous_fst).add (continuous_z.comp continuous_snd)).add
        (continuous_twist h k))
  continuous_inv := continuous_mk continuous_v
    (continuous_z.add (continuous_twist continuous_v continuous_v))

/-- Central elements with only finitely many different rows. -/
def finiteRows : Subgroup Cube where
  carrier := {g | g.v = 0 ∧ (range g.z).Finite}
  one_mem' := ⟨rfl, finite_range_const⟩
  mul_mem' := by
    rintro g h ⟨hg, hs⟩ ⟨hh, ht⟩
    change g.v + h.v = 0 ∧ (range (g.z + h.z + twist g.v h.v)).Finite
    rw [hg, hh, zero_add, twist_zero_left, add_zero]
    refine ⟨rfl, ((hs.prod ht).image (fun p => p.1 + p.2)).subset ?_⟩
    rintro _ ⟨i, rfl⟩
    exact ⟨(g.z i, h.z i), ⟨mem_range_self _, mem_range_self _⟩, rfl⟩
  inv_mem' := by
    rintro ⟨v, z⟩ ⟨hv, hz⟩
    change v = 0 at hv
    subst v
    change (central z)⁻¹ ∈ {g | g.v = 0 ∧ (range g.z).Finite}
    rw [central_inv]
    exact ⟨rfl, hz⟩

private theorem bit_open (a : ZMod 2) : IsOpen {g : Cube | g.v.2.2 = a} :=
  (isOpen_discrete {a}).preimage continuous_v.snd.snd

private theorem square_mapsTo (H : Subgroup Cube) :
    MapsTo (fun g : Cube => g * g) ({g | g.v.2.2 = 0} ∩ (H : Set Cube))
      (↑(H ⊓ finiteRows) : Set Cube) := by
  rintro g ⟨hg, hH⟩
  refine ⟨H.mul_mem hH hH, ?_⟩
  change g * g ∈ finiteRows
  rw [square]
  refine ⟨rfl, (finite_range (fun a : ZMod 2 => fun j => a * g.v.2.1 j)).subset ?_⟩
  rintro _ ⟨i, rfl⟩
  refine ⟨g.v.1 i, ?_⟩
  change g.v.2.2 = 0 at hg
  funext j
  simp [central, twist, hg]

variable {H : Subgroup Cube}

/-- Every rank-one matrix belongs to the closure. The open bit condition allows
approximation by elements of the dense subgroup before taking squares. -/
theorem rankOne_mem (hH : Dense (H : Set Cube)) (x y : Index → ZMod 2) :
    central (fun i j => x i * y j) ∈ (H ⊓ finiteRows).topologicalClosure := by
  let g : Cube := ⟨(x, y, 0), 0⟩
  have hg := (square_mapsTo H).closure (continuous_id.mul continuous_id)
    (hH.open_subset_closure_inter (bit_open 0) (show g.v.2.2 = 0 from rfl))
  change g * g ∈ (H ⊓ finiteRows).topologicalClosure at hg
  rw [square] at hg
  have he : twist g.v g.v = fun i j => x i * y j := by
    funext i j
    simp [g, twist]
  rwa [he] at hg

/-- All matrices are in this closure, by finite sums of single rows and a limit. -/
theorem central_mem (hH : Dense (H : Set Cube)) (z : Rows) :
    central z ∈ (H ⊓ finiteRows).topologicalClosure := by
  classical
  let cut (s : Finset Index) : Rows := fun i => if i ∈ s then z i else 0
  have hcut (s : Finset Index) : central (cut s) ∈ (H ⊓ finiteRows).topologicalClosure := by
    induction s using Finset.induction_on with
    | empty =>
      have he : cut ∅ = 0 := by
        funext i
        simp [cut]
      rw [he]
      exact (H ⊓ finiteRows).topologicalClosure.one_mem
    | @insert i s hi ih =>
      let x : Index → ZMod 2 := fun j => if j = i then 1 else 0
      have he : cut (insert i s) = (fun j k => x j * z i k) + cut s := by
        funext j k
        by_cases h : j = i
        · subst j
          simp [x, cut, hi]
        · simp [x, cut, h]
      rw [he, ← central_mul]
      exact (H ⊓ finiteRows).topologicalClosure.mul_mem (rankOne_mem hH x (z i)) ih
  have ht : Tendsto cut atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset Index)] with s hs
    simp [cut, Finset.singleton_subset_iff.mp hs]
  have hc : Continuous central := continuous_mk continuous_const continuous_id
  exact (H ⊓ finiteRows).isClosed_topologicalClosure.mem_of_tendsto
    ((hc.tendsto _).comp ht) (Eventually.of_forall hcut)

/-- For a lift with final bit one, its square lies outside the closure of every
countable set of central elements with finitely many different rows. -/
theorem square_not_mem_closure {g : Cube} (hg : g.v.2.2 = 1) {D : Set Cube}
    (hD : D ⊆ finiteRows) (hc : D.Countable) : g * g ∉ closure D := by
  have : Countable D := hc.to_subtype
  obtain ⟨i, j, hij, hx, hr⟩ := common_pair g.v.1 (fun d : D => d.val.z)
    (fun d => (hD d.property).2.countable)
  have hclosed : IsClosed {d : Cube | d.z i = d.z j} :=
    isClosed_eq ((continuous_apply i).comp continuous_z) ((continuous_apply j).comp continuous_z)
  have hd : D ⊆ {d : Cube | d.z i = d.z j} := fun d h => hr ⟨d, h⟩
  intro h
  have he : (g * g).z i = (g * g).z j := closure_minimal hd hclosed h
  rw [square] at he
  have he' := congrFun he i
  simp [central, twist, diagonal, hx, hg, hij.symm] at he'

/-- Every dense subgroup of the compact Hausdorff group `Cube` fails countable tightness. -/
theorem not_countablyTight (hH : Dense (H : Set Cube)) : ¬ CountablyTightSpace H := by
  obtain ⟨g, hg, hb⟩ := hH.exists_mem_open (bit_open 1) ⟨⟨(0, 0, 1), 0⟩, rfl⟩
  let p : H := ⟨g * g, H.mul_mem hg hg⟩
  let A := {h : H | h.val ∈ finiteRows}
  have hp : p ∈ closure A := by
    rw [closure_subtype]
    have hs : (↑(H ⊓ finiteRows) : Set Cube) ⊆ Subtype.val '' A :=
      fun d hd => ⟨⟨d, hd.1⟩, hd.2, rfl⟩
    apply closure_mono hs
    change g * g ∈ (H ⊓ finiteRows).topologicalClosure
    rw [square]
    exact central_mem hH _
  intro ht
  obtain ⟨D, hD, hc, hd⟩ := ht.out A p hp
  refine square_not_mem_closure (g := g) hb ?_ (hc.image Subtype.val) (closure_subtype.mp hd)
  rintro _ ⟨d, h, rfl⟩
  exact hD h

open ArhangelskiiTkachenkoGroups1 ArhangelskiiTkachenkoGroups2

/-- TBE-OP-0454. A sequential dense subgroup would be countably tight. -/
theorem not_denseSequentialSubgroup : ¬ At414CompactGroupDenseSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

/-- TBE-OP-0232. A compact group can have no countably tight dense subgroup. -/
theorem not_denseCountablyTightSubgroup : ¬ At414CompactGroupDenseCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-0653. The countably compact monolithic variant still requires countable tightness. -/
theorem not_denseCountablyCompactMonolithicTightSubgroup :
    ¬ At414CompactGroupDenseCountablyCompactMonolithicTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1135. The counterexample also excludes countably compact dense subgroups
of countable tightness. -/
theorem not_denseCountablyCompactCountablyTightSubgroup :
    ¬ CompactGroupDenseCountablyCompactCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1136. Adding countable compactness to sequentiality also fails. -/
theorem not_denseCountablyCompactSequentialSubgroup :
    ¬ CompactGroupDenseCountablyCompactSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, _, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp0454

end
end

end _Consolidated_002
