/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchSource
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Support

/-!
# Binary branch factors

Use the binary construction of CohenCompacta, following the branch
description in Dow's Set-Theoretic update on Topology, §4. An observation
at the first divergence determines all disagreement numbers and hence
the reading at an off-path node.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting

/-- Fix a numbering of every countable initial segment. -/
def numbering (i : OmegaOne) : Iio i ↪ ℕ := by
  have := (OmegaOne.countable_Iio i).to_subtype
  exact ⟨_, (Countable.exists_injective_nat (Iio i)).choose_spec⟩

namespace Binary

/-- The binary coordinates of a branch. -/
def values : Branch ≃ (OmegaOne → Bool) :=
  ⟨Branch.bit, Branch.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- Only the first row of the assigned sequence is needed. -/
def dye (f : Node → Ink) : Colouring := ⟨numbering, fun t ↦ f t 0⟩

/-- The readings at a node use labels along its own stem. -/
theorem read_same (f g : Node → Ink) (x : Branch) (t : Node)
    (h : ∀ u ∈ locations t, f u = g u) : (dye f).read x t = (dye g).read x t := by
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    change (dye f).read x t = (dye g).read x t
    by_cases he : path x i = t
    · rw [← he, Colouring.along, Colouring.along]
    have hr (j : Iio t.1) : (dye f).read x (ancestor t j) = (dye g).read x (ancestor t j) := by
      apply ih j.val j.property (ancestor t j).2
      rintro _ (rfl | ⟨k, rfl⟩)
      · exact h _ (Or.inr (mem_range_self j))
      exact h _ (Or.inr ⟨⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩, rfl⟩)
    have hd : (dye f).disagreements x t = (dye g).disagreements x t := by
      ext n
      simp only [Colouring.disagreements, mem_ofPred_eq, hr]
      rfl
    rw [Colouring.off (t := t) _ he, Colouring.off (t := t) _ he, hd]
    exact congrArg (fun l : Ink ↦ l 0 _) (h t (Or.inl rfl))

/-- A direction is the least numbered row disagreement. -/
def data : Source Branch Bool Bool where
  val := values
  inside := (· = ·)
  read f := (dye f).read
  close f x t n := path x t.1 ≠ t ∧ sInf ((dye f).disagreements x t) = n
  input f g t h x n := by
    have hr (j : Iio t.1) : (dye f).read x (ancestor t j) = (dye g).read x (ancestor t j) := by
      apply read_same
      rintro _ (rfl | ⟨k, rfl⟩)
      · exact h j
      exact h ⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩
    have hd : (dye f).disagreements x t = (dye g).disagreements x t := by
      ext n
      simp only [Colouring.disagreements, mem_ofPred_eq, hr]
      rfl
    rw [hd]
  output f g t h x := read_same f g x t h
  apart a := ⟨!a, !a, a, rfl, rfl, by cases a <;> simp⟩

private theorem token_at {x : Branch} {t : Node} {j : Iio t.1}
    (hj : path x j.val = ancestor t j) (hv : x.bit j.val ≠ t.2 j) :
    token x j.val = opposite t j := by
  refine Prod.ext hj ?_
  change x.bit j.val = !t.2 j
  cases he : x.bit j.val <;> cases ht : t.2 j <;> simp_all

private theorem visible_token {x : Branch} {t : Node} {j : Iio t.1}
    (hj : path x j.val = ancestor t j) (hv : x.bit j.val ≠ t.2 j) :
    raw data.val data.inside x (opposite t j) :=
  ⟨hj, congrArg Prod.snd (token_at hj hv)⟩

private theorem token_imp {y : Branch} {t : Node} {j : Iio t.1}
    (hy : raw data.val data.inside y (opposite t j)) :
    token y j.val = opposite t j ∧ path y t.1 ≠ t := by
  refine ⟨Prod.ext hy.1 hy.2, exit_off (v := values) (K := Set.univ) (x := y) (t := t)
    ⟨j, hy.1, ?_, trivial⟩⟩
  have h : y.bit j.val = !t.2 j := hy.2
  change y.bit j.val ≠ t.2 j
  rw [h]
  cases t.2 j <;> decide

/-- Visible divergences supply sufficient observations. -/
theorem enough (f : Node → Ink) :
    Adequate data.plan f (raw data.val data.inside) (data.test f) (common data.val) := by
  apply data.adequate f (dye f).along
  intro x q h j hj hv
  refine ⟨!q.1.2 j, visible_token (t := q.1) (j := j) hj hv, fun y hy ↦ ?_⟩
  have hx := visible_token (t := q.1) (j := j) hj hv
  obtain ⟨he, ho⟩ := token_imp (t := q.1) (j := j) hy
  change (dye f).read y q.1 = q.2
  change (dye f).read x q.1 = q.2 at h
  rw [(dye f).off ho, Colouring.same_direction he (token_imp hx).1, ← (dye f).off (token_imp hx).2]
  exact h

/-- Finitely many path tests refine every neighbourhood. -/
theorem basic (f : Node → Ink) (x : Branch) (U : Set Branch)
    (ho : @IsOpen _ (dye f).chart.topology U) (hx : x ∈ U) :
    ∃ F, Holds (raw data.val data.inside) x F ∧ ∀ y, Holds (data.test f) y F → y ∈ U := by
  classical
  obtain ⟨W, hw, rfl⟩ := ho
  obtain ⟨S, V, hV, hW⟩ := isOpen_pi_iff.mp hw _ hx
  choose G hg using (dye f).localRead x
  refine ⟨(S.biUnion G).image (token x), ?_, fun y hy ↦ ?_⟩
  · intro q hq
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hq
    exact ⟨rfl, rfl⟩
  apply hW
  intro t ht
  have he := hg t y fun i hi ↦ hy _ (Finset.mem_image_of_mem (token x)
    (Finset.mem_biUnion.mpr ⟨t, ht, hi⟩))
  change (dye f).read y t ∈ V t
  rw [he]
  exact (hV t ht).2

private theorem directions (f : Node → Ink) {Y : Set Branch} {K : Set Node} (t : Node)
    (hm : Marked (common values) Y K) (ht : t ∉ K)
    (hi : ((dye f).directions Y t).Infinite) :
    (outputs (data.plan.dir f t) (raw data.val data.inside) Y K).Infinite := by
  let A := {x ∈ Y | ¬ (ExitAt values K x t ∨ (stem values x t.1 = t ∧ t ∈ K))}
  have ha : A.Finite := exceptional hm t
  apply (hi.sdiff (ha.image fun x ↦ sInf ((dye f).disagreements x t))).mono
  rintro _ ⟨⟨x, hx, _, rfl⟩, hn⟩
  have he : ExitAt values K x t := by
    by_contra h
    exact hn ⟨x, ⟨hx, fun h' ↦ ht ((h'.resolve_left h).2)⟩, rfl⟩
  obtain ⟨j, hj, hv, hk⟩ := he
  have ho := visible_token (t := t) (j := j) hj hv
  refine ⟨opposite t j, ⟨Or.inr (mem_range_self j), ?_⟩, hk, x, hx, ho⟩
  intro y hy
  obtain ⟨he, hoff⟩ := token_imp (t := t) (j := j) hy
  exact ⟨hoff, congrArg sInf (Colouring.same_direction he (token_imp ho).1)⟩

/-- Binary labels give a factor for the product theorem. -/
def factor (s : Schedule path) (b : Bool) (f : Node → Ink) :
    Factor (tree values s (· = ·)) data.plan b f where
  top := (dye f).chart.topology
  test := data.test f
  along x q h := by
    have he := (dye f).along x q.1.1
    rw [show path x q.1.1 = q.1 from h.1] at he
    exact he.trans h.2
  op q := by
    let _ := (dye f).chart.topology
    exact (isOpen_discrete {q.2}).preimage
      ((continuous_apply q.1).comp (dye f).chart.embedding.continuous)
  base := basic f
  change := data.alternative s b f
  adequate := enough f
  split Y K hm t ht hbr x hacc F hF hb he := by
    classical
    obtain ⟨q, hq, rfl⟩ := he
    let i := q.1.1
    have hp : path x i = q.1 := (hF q hq).1
    have hthin : {y ∈ Y | path y i = path x i}.Finite := by
      apply (exceptional (v := values) hm q.1).subset
      rintro y ⟨hy, hy'⟩
      exact ⟨hy, fun h ↦ exit_off (h.resolve_right fun h' ↦ ht h'.2) (hy'.trans hp)⟩
    have hpre (G : Finset OmegaOne) (hg : ∀ j ∈ G, j < i) :
        ((dye f).chart.trace Y x G).Infinite := by
      have hv : Holds (raw values (· = ·)) x (G.image (token x)) := by
        intro u hu
        obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hu
        exact ⟨rfl, rfl⟩
      apply (hacc _ hv ?_).mono
      · exact fun y hy ↦ ⟨hy.1, fun j hj ↦ hy.2 _ (Finset.mem_image_of_mem _ hj)⟩
      intro u hu
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hu
      exact (s.earlier b x _ _ (hg j hj)).trans_eq (congrArg (fun t ↦ s.time (b, t)) hp)
    have hi := (dye f).infinite_directions hthin hpre
    rw [hp] at hi
    have hit := hbr.bits (directions f _ hm ht hi) (x.bit i)
    have hgood : {n ∈ (dye f).directions Y (path x i) |
        (dye f).paint (path x i) n = x.bit i}.Infinite := by
      rw [hp]
      apply hit.mono
      rintro n ⟨⟨u, hu, _, y, hy, hy'⟩, hn⟩
      exact ⟨⟨y, hy, hu.2 y hy'⟩, hn⟩
    let G := (F.image fun r ↦ r.1.1).filter (· < i)
    apply ((dye f).infinite_hits hgood G (fun _ h ↦ (Finset.mem_filter.mp h).2)).mono
    rintro y ⟨⟨hy, hg⟩, hy'⟩
    refine ⟨hy, fun r hr ↦ ?_⟩
    have hpr : path x r.1.1 = r.1 := (hF r hr).1
    have hm' : StrictMono (fun j ↦ s.time (b, path x j)) := fun _ _ h ↦ s.earlier b x _ _ h
    have hle : r.1.1 ≤ i := hm'.le_iff_le.mp (by
      change s.time (b, path x r.1.1) ≤ s.time (b, path x i)
      rw [hp, hpr]
      exact hb r hr)
    change (dye f).read y r.1 = r.2
    refine Eq.trans ?_ (show x.bit r.1.1 = r.2 from (hF r hr).2)
    rw [← hpr]
    rcases hle.lt_or_eq with hl | hl
    · exact hg _ (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem (fun r ↦ r.1.1) hr, hl⟩)
    · exact hl.symm ▸ hy'

end Binary

end TopologyByExample.OpenProblems.Resolved.CohenProducts
