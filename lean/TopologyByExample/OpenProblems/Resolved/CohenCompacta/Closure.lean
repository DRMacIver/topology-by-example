/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Support

/-!
# Countable selections from the splitting principle for relations

Close a set of real codes under first differences, ancestors and representatives
for finite patterns. The image of the selected labels under the relation at a
node is exactly the set of directions computed from truncated branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BinarySplitting

/-- Branch observations present in a family. -/
def observed (e : Label) (A : Set Branch) : Set Code :=
  {r | ∃ x ∈ A, ∃ j : OmegaOne, e (token x j) = r}

/-- Nodes for which at least one next bit is coded. -/
def nodes (e : Label) (L : Set Code) : Set Node :=
  {t | ∃ u : Bool, e (t, u) ∈ L}

private theorem nodes_countable (e : Label) {L : Set Code} (h : L.Countable) :
    (nodes e L).Countable := by
  apply ((h.preimage e.injective).image Prod.fst).mono
  rintro t ⟨u, hu⟩
  exact ⟨(t, u), hu, rfl⟩

/-- Selected branches from a family. -/
def selected (b : Branch ↪ Code) (A : Set Branch) (L : Set Code) : Set Branch :=
  {x ∈ A | b x ∈ L}

private theorem first_difference (x y : Branch) (h : x ≠ y) :
    ∃ i, path x i = path y i ∧ x.bit i ≠ y.bit i := by
  let J := {i | x.bit i ≠ y.bit i}
  have hj : J.Nonempty := by
    by_contra hn
    have he : x.bit = y.bit := funext fun i ↦ by_contra fun hi ↦ hn ⟨i, hi⟩
    cases x
    cases y
    exact h (congrArg Branch.mk he)
  let i := wellFounded_lt.min J hj
  refine ⟨i, congrArg (Sigma.mk i) (funext fun k ↦ ?_), wellFounded_lt.min_mem J hj⟩
  exact by_contra fun hk ↦ wellFounded_lt.not_lt_min J (show k.val ∈ J from hk) k.property

variable (D : Colouring) (e : Label) (b : Branch ↪ Code) (a : Node ↪ Code)

/-- A finite request retains representatives for the indicated observations
and avoids a finite set of previously selected branches. -/
private def Represents (A F W : Set Code) (Y : Set Branch) : Prop :=
  ∀ x ∈ Y, ∃ y ∈ Y, b y ∈ W ∧ (b y ∈ F ↔ b x ∈ F) ∧
    ∀ q : Node × Bool, e q ∈ A → D.read y q.1 = D.read x q.1 ∧
      (token y q.1.1 = q ↔ token x q.1.1 = q)

private theorem representatives (F : Finset Code) (Y : Set Branch) :
    ∃ W : Set Code, W.Countable ∧ Represents D e b F F W Y := by
  classical
  let T := e ⁻¹' (↑F : Set Code)
  have ht : T.Finite := F.finite_toSet.preimage_embedding e
  let _ : Fintype T := ht.fintype
  let view (x : Branch) : Prop × (T → Bool × Prop) :=
    (b x ∈ F, fun q ↦ (D.read x q.val.1, token x q.val.1.1 = q.val))
  let g (x : Y) := view x.val
  let pick (p : range g) := (rangeFactorization_surjective p).choose
  refine ⟨range fun p ↦ b (pick p).val, countable_range _, fun x hx ↦ ?_⟩
  let p := rangeFactorization g ⟨x, hx⟩
  have hp : view (pick p).val = view x :=
    congrArg Subtype.val (rangeFactorization_surjective p).choose_spec
  refine ⟨(pick p).val, (pick p).property, mem_range_self p, iff_of_eq (congrArg Prod.fst hp),
    fun q hq ↦ ?_⟩
  have he := congrFun (congrArg Prod.snd hp) (⟨q, hq⟩ : T)
  exact ⟨congrArg Prod.fst he, iff_of_eq (congrArg Prod.snd he)⟩

private theorem structural (F : Finset Code) :
    ∃ U : Set Code, U.Countable ∧
    (∀ t, a t ∈ F → t ∈ nodes e U) ∧
    (∀ t ∈ nodes e F, ∀ j : Iio t.1, ancestor t j ∈ nodes e U) ∧
    (∀ x, b x ∈ F → ∀ t ∈ nodes e F, ∀ j ≤ t.1, e (token x j) ∈ U) ∧
    (∀ x, b x ∈ F → ∀ y, b y ∈ F → x ≠ y →
      ∃ i, path x i ∈ nodes e U ∧ path x i = path y i ∧ x.bit i ≠ y.bit i) := by
  classical
  let X := b ⁻¹' (↑F : Set Code)
  let T := nodes e F
  let I := a ⁻¹' (↑F : Set Code)
  have : Countable X := (F.finite_toSet.preimage_embedding b).countable.to_subtype
  have : Countable T := (nodes_countable e F.finite_toSet.countable).to_subtype
  have : Countable I := (F.finite_toSet.preimage_embedding a).countable.to_subtype
  have : ∀ t : T, Countable (Iio t.val.1) := fun _ ↦ (OmegaOne.countable_Iio _).to_subtype
  have : ∀ t : T, Countable (Iic t.val.1) := fun _ ↦ (OmegaOne.countable_Iic _).to_subtype
  let diff (x y : X) :=
    if h : x.val ≠ y.val then (first_difference x.val y.val h).choose else ⊥
  let U₁ := range fun t : I ↦ e (t.val, false)
  let U₂ := ⋃ t : T, range fun j : Iio t.val.1 ↦ e (ancestor t.val j, false)
  let U₃ := ⋃ x : X, ⋃ t : T, range fun j : Iic t.val.1 ↦ e (token x.val j.val)
  let U₄ := ⋃ x : X, range fun y : X ↦ e (token x.val (diff x y))
  refine ⟨U₁ ∪ U₂ ∪ U₃ ∪ U₄, ?_, ?_, ?_, ?_, ?_⟩
  · exact (((countable_range _).union (countable_iUnion fun _ ↦ countable_range _)).union
      (countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_range _)).union
        (countable_iUnion fun _ ↦ countable_range _)
  · intro t ht
    exact ⟨false, Or.inl (Or.inl (Or.inl (mem_range_self (⟨t, ht⟩ : I))))⟩
  · intro t ht j
    exact ⟨false, Or.inl (Or.inl (Or.inr (mem_iUnion.mpr
      ⟨(⟨t, ht⟩ : T), mem_range_self j⟩)))⟩
  · intro x hx t ht j hj
    exact Or.inl (Or.inr (mem_iUnion.mpr ⟨(⟨x, hx⟩ : X), mem_iUnion.mpr
      ⟨(⟨t, ht⟩ : T), mem_range_self (⟨j, hj⟩ : Iic t.1)⟩⟩))
  · intro x hx y hy hne
    let z : X := ⟨x, hx⟩
    let w : X := ⟨y, hy⟩
    refine ⟨diff z w, ⟨x.bit (diff z w), Or.inr
      (mem_iUnion.mpr ⟨z, mem_range_self w⟩)⟩, ?_⟩
    have he : diff z w = (first_difference x y hne).choose := dite_eq_left hne
    rw [he]
    exact (first_difference x y hne).choose_spec

private structure ClosedCodes (L : Set Code) : Prop where
  small : L.Countable
  inv : ∀ t, a t ∈ L → t ∈ nodes e L
  down : ∀ t ∈ nodes e L, ∀ j : Iio t.1, ancestor t j ∈ nodes e L
  seen : ∀ x, b x ∈ L → ∀ t ∈ nodes e L, ∀ j ≤ t.1, e (token x j) ∈ L
  diff : ∀ x, b x ∈ L → ∀ y, b y ∈ L → x ≠ y →
    ∃ i, path x i ∈ nodes e L ∧ path x i = path y i ∧ x.bit i ≠ y.bit i

private theorem nodes_mono {U L : Set Code} (hu : U ⊆ L) : nodes e U ⊆ nodes e L := by
  rintro t ⟨u, h⟩
  exact ⟨u, hu h⟩

private def Repeats (L : Set Code) (A : Set Branch) : Prop :=
  ∀ F : Finset Code, (↑F : Set Code) ⊆ L → Represents D e b F F L A

private theorem closed_codes (S : Rows) (hs : S.Splitting) (A B : Set Branch) :
    ∃ L : Set Code, ClosedCodes e b a L ∧ Repeats D e b L A ∧ Repeats D e b L B ∧
      ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
        SplitsImage (S.row i) R (observed e A ∩ L) ∧
        SplitsImage (S.row i) R (observed e B ∩ L) := by
  classical
  choose U hu hi hd hseen hdiff using structural e b a
  choose V hv hA using fun F ↦ representatives D e b F A
  choose W hw hB using fun F ↦ representatives D e b F B
  obtain ⟨L, hl, hclosed, hsplit⟩ := hs (observed e A) (observed e B)
    (fun F ↦ U F ∪ V F ∪ W F) (fun F ↦ ((hu F).union (hv F)).union (hw F))
  have hU (F : Finset Code) (hF : (↑F : Set Code) ⊆ L) : U F ⊆ L :=
    fun _ h ↦ hclosed F hF (Or.inl (Or.inl h))
  refine ⟨L, ⟨hl, ?_, ?_, ?_, ?_⟩, ?_, ?_, hsplit⟩
  · intro t ht
    exact nodes_mono e (hU {a t} (by simpa)) (hi _ t (by simp))
  · rintro t ⟨u, hu⟩ j
    exact nodes_mono e (hU {e (t, u)} (by simpa)) (hd _ t ⟨u, by simp⟩ j)
  · rintro x hx t ⟨u, hu⟩ j hj
    apply hU {b x, e (t, u)} (by simp [Set.insert_subset_iff, hx, hu])
    exact hseen _ x (by simp) t ⟨u, by simp⟩ j hj
  · intro x hx y hy hne
    obtain ⟨i, hi, hip⟩ := hdiff {b x, b y} x (by simp) y (by simp) hne
    exact ⟨i, nodes_mono e (hU _ (by simp [Set.insert_subset_iff, hx, hy])) hi, hip⟩
  · intro F hF x hx
    obtain ⟨y, hy, hyV, h⟩ := hA F x hx
    exact ⟨y, hy, hclosed F hF (Or.inl (Or.inr hyV)), h⟩
  · intro F hF x hx
    obtain ⟨y, hy, hyW, h⟩ := hB F x hx
    exact ⟨y, hy, hclosed F hF (Or.inr hyW), h⟩

private theorem bounded_cut {L : Set Code} (hc : ClosedCodes e b a L) :
    ∃ δ : OmegaOne, (∀ t ∈ nodes e L, t.1 < δ) ∧
      ∀ x, b x ∈ L → ∀ j < δ, e (token x j) ∈ L := by
  let J := {i : OmegaOne | ∀ t ∈ nodes e L, t.1 < i}
  have hj : J.Nonempty := by
    obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable
      ((nodes_countable e hc.small).image Sigma.fst)
    obtain ⟨j, hj⟩ := exists_gt i
    exact ⟨j, fun t ht ↦ lt_of_le_of_lt (hi (mem_image_of_mem _ ht)) hj⟩
  refine ⟨wellFounded_lt.min J hj, wellFounded_lt.min_mem J hj, ?_⟩
  intro x hx j h
  by_contra hn
  exact wellFounded_lt.not_lt_min J
    (show j ∈ J from fun t ht ↦ lt_of_not_ge (fun hle ↦ hn (hc.seen x hx t ht j hle))) h

private theorem recurrent {L : Set Code} {A : Set Branch}
    (hr : Repeats D e b L A) (x : Branch) (hx : x ∈ A)
    (hn : x ∉ selected b A L) (T : Finset Node) (hT : ∀ t ∈ T, t ∈ nodes e L) :
    {y ∈ selected b A L | D.samePattern T x y}.Infinite := by
  classical
  intro hfin
  choose u hu using hT
  let codes := T.attach.image fun t ↦ e (t.val, u t.val t.property)
  let F := codes ∪ hfin.toFinset.image b
  have hF : (↑F : Set Code) ⊆ L := by
    intro r h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp h
      exact hu t.val t.property
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h
    exact (hfin.mem_toFinset.mp hy).1.2
  obtain ⟨y, hy, hyl, hyF, hv⟩ := hr F hF x hx
  have he : D.samePattern T x y := by
    intro t ht
    apply (hv (t, u t ht) ?_).1
    exact Finset.mem_union_left _ (Finset.mem_image.mpr
      ⟨⟨t, ht⟩, Finset.mem_attach _ _, rfl⟩)
  have hy' : y ∈ hfin.toFinset := hfin.mem_toFinset.mpr ⟨⟨hy, hyl⟩, he⟩
  exact hn ⟨hx, hF (hyF.mp (Finset.mem_union_right _ (Finset.mem_image_of_mem b hy')))⟩

open Colouring

private theorem short_of_token {x : Branch} {t : Node} {j : Iio t.1} {δ : OmegaOne}
    (hx : token x j.val = opposite t j) (hj : j.val < δ) :
    ¬ agreesBelow x t δ := by
  intro h
  have he : x.bit j.val = !t.2 j := congrArg Prod.snd hx
  simp [h j hj] at he

private theorem directions_eq {L : Set Code} {A : Set Branch} {δ : OmegaOne}
    (hr : Repeats D e b L A)
    (hd : ∀ t ∈ nodes e L, t.1 < δ)
    (hseen : ∀ x, b x ∈ L → ∀ j < δ, e (token x j) ∈ L) (t : Node) :
    D.truncated (selected b A L) δ t = numbers (D.relation e t) (observed e A ∩ L) := by
  classical
  ext n
  constructor
  · rintro ⟨x, ⟨hx, hxl⟩, ha, rfl⟩
    have hoff : path x t.1 ≠ t := by
      rcases t with ⟨i, s⟩
      intro ht
      change path x i = ⟨i, s⟩ at ht
      apply ha
      rw [← ht]
      exact fun _ _ ↦ rfl
    obtain ⟨j, hj⟩ := diverges hoff
    have hj' : j.val < δ := by
      by_contra hn
      exact ha fun k hk ↦ bits_before hj k (show k.val < j.val from
        lt_of_lt_of_le hk (le_of_not_gt hn))
    refine ⟨e (token x j.val), ⟨⟨x, hx, j.val, rfl⟩, hseen x hxl j.val hj'⟩,
      mem_iUnion.mpr ⟨j, x, hj, ?_⟩⟩
    rw [hj, D.shorter_disagreements ha]
  · rintro ⟨r, ⟨⟨x, hx, k, rfl⟩, hL⟩, h⟩
    obtain ⟨j, y, hy, he⟩ := mem_iUnion.mp h
    obtain ⟨hk, rfl⟩ := Prod.mk.inj he
    have heq := e.injective hk
    have hk' : k = j.val := congrArg (fun q : Node × Bool ↦ q.1.1) heq
    subst k
    obtain ⟨z, hz, hzl, _, hz'⟩ := hr {e (token x j.val)} (by simpa) x hx
    have ht : token z j.val = opposite t j :=
      ((hz' (token x j.val) (by simp)).2.mpr rfl).trans heq
    have hnode : ancestor t j ∈ nodes e L := ⟨!t.2 j, hk ▸ hL⟩
    have ha := short_of_token ht (show j.val < δ from hd _ hnode)
    exact ⟨z, ⟨hz, hzl⟩, ha, congrArg sInf
      ((D.shorter_disagreements ha).trans (same_direction ht hy))⟩

private theorem thin {L : Set Code} {A : Set Branch} {δ : OmegaOne}
    (hc : ClosedCodes e b a L)
    (hd : ∀ t ∈ nodes e L, t.1 < δ)
    (hseen : ∀ x, b x ∈ L → ∀ j < δ, e (token x j) ∈ L) :
    ∀ t ∉ nodes e L, {y ∈ selected b A L | agreesBelow y t δ}.Finite := by
  intro t ht
  apply Set.Subsingleton.finite
  rintro x ⟨⟨_, hx⟩, hx'⟩ y ⟨⟨_, hy⟩, hy'⟩
  by_contra hn
  obtain ⟨i, hi, _, hne⟩ := hc.diff x hx y hy hn
  have hiδ : i < δ := hd _ hi
  by_cases h : i < t.1
  · exact hne ((hx' ⟨i, h⟩ hiδ).trans (hy' ⟨i, h⟩ hiδ).symm)
  have htδ := lt_of_le_of_lt (le_of_not_gt h) hiδ
  have hp : path x t.1 = t :=
    congrArg (Sigma.mk t.1) (funext fun j ↦ hx' j (lt_trans (mem_Iio.mp j.property) htδ))
  apply ht
  have hnode : path x t.1 ∈ nodes e L := ⟨x.bit t.1, hseen x hx _ htδ⟩
  exact hp ▸ hnode

private theorem selection (S : Rows) (hp : ∀ t, D.paint t = S.row (a t))
    (hf : ∀ t, a t ∉ S.bad (D.relation e t))
    {L : Set Code} {A : Set Branch} {δ : OmegaOne}
    (hc : ClosedCodes e b a L) (hr : Repeats D e b L A)
    (hd : ∀ t ∈ nodes e L, t.1 < δ)
    (hseen : ∀ x, b x ∈ L → ∀ j < δ, e (token x j) ∈ L)
    (hsplit : ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
      SplitsImage (S.row i) R (observed e A ∩ L)) :
    D.Selection A (selected b A L) δ (nodes e L) where
  small := (hc.small.preimage b.injective).mono (fun _ h ↦ h.2)
  subset := fun _ h ↦ h.1
  recurs := recurrent D e b hr
  thin := thin e b a hc hd hseen
  split t ht := by
    rw [directions_eq D e b hr hd hseen, hp]
    exact hsplit _ (D.countable_relation e t) _ (fun h ↦ ht (hc.inv t h)) (hf t)

/-- Splitting images of countable relations on two sets of reals implies
the simultaneous selection principle on the binary tree. -/
theorem Rows.exists_colouring (S : Rows) (hs : S.Splitting)
    (hc : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ∃ D : Colouring, D.SelectionPrinciple := by
  obtain ⟨⟨b⟩, ⟨e⟩, ⟨pool⟩⟩ := exists_codes hc
  obtain ⟨D, a, hp, hf⟩ := S.assign e pool
  refine ⟨D, fun A B ↦ ?_⟩
  obtain ⟨L, hl, hA, hB, hsplit⟩ := closed_codes D e b a S hs A B
  obtain ⟨δ, hd, hseen⟩ := bounded_cut e b a hl
  refine ⟨selected b A L, selected b B L, δ, nodes e L, nodes_countable e hl.small,
    fun x i j hi hj ↦ hl.down (path x i) hi ⟨j, hj⟩,
    selection D e b a S hp hf hl hA hd hseen (fun R hR i hi h ↦ (hsplit R hR i hi h).1),
    selection D e b a S hp hf hl hB hd hseen (fun R hR i hi h ↦ (hsplit R hR i hi h).2), ?_⟩
  rintro x ⟨_, hx⟩ y ⟨_, hy⟩ heq
  by_contra hn
  obtain ⟨i, hi, he, hne⟩ := hl.diff x hx y hy hn
  apply hne
  have h := heq (path x i) hi
  rw [D.along, he, D.along] at h
  exact h

end TopologyByExample.BinarySplitting
