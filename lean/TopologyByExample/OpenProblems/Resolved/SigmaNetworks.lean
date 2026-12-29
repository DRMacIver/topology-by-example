/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Order.KonigLemma

/-!
# Discrete closed networks for Nagami's Σ-spaces

Fix a locally finite level of the original network and well-order its
members as labels. Cut the labelled closed pieces by further members
of the network, requiring that each cut meet only finitely many pieces.
Release a piece when it misses every parent with smaller label. At each
step, combining the released pieces with common label gives a discrete
family. If a member of the countably compact cover is never captured,
there is an infinite branch of retained pieces with a fixed label.
Kőnig's infinity lemma then produces such a branch with a smaller label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SigmaNetworks

private theorem coherent {α : ℕ → Type} [∀ n, Finite (α n)] [∀ n, Nonempty (α n)]
    (prev : ∀ n, α (n + 1) → α n) :
    ∃ f : ∀ n, α n, ∀ n, prev n (f (n + 1)) = f n := by
  let π : ∀ {i j : ℕ}, i ≤ j → α j → α i := fun {i j} h =>
    Nat.leRecOn (motive := fun k => α k → α i) h (fun {k} g => g ∘ prev k) id
  have hrefl : ∀ ⦃i⦄ (a : α i), π le_rfl a = a := by
    intro i a
    simp only [π, Nat.leRecOn_self, id_eq]
  have hsucc : ∀ ⦃i j⦄ (h : i ≤ j) (a : α (j + 1)),
      π (Nat.le_add_right_of_le h) a = π h (prev j a) := by
    intro i j h a
    simp only [π, Nat.leRecOn_succ h, comp_apply]
  have htrans : ∀ ⦃i j k⦄ (h : i ≤ j) (l : j ≤ k) (a : α k),
      π h (π l a) = π (h.trans l) a := by
    intro i j k h l
    induction k, l using Nat.le_induction with
    | base => intro a; rw [hrefl]
    | succ k l ih =>
      intro a
      rw [hsucc l, hsucc (h.trans l)]
      exact ih _
  obtain ⟨f, hf⟩ := exists_seq_forall_proj_of_forall_finite (α := α) π hrefl htrans
    (fun _ _ => Set.toFinite _)
  refine ⟨f, fun n => ?_⟩
  have h := hf n.le_succ
  rw [hsucc (Nat.le_refl n), hrefl] at h
  exact h

variable {X : Type}

private abbrev Piece (X : Type) := Set X × Set X

private def hits (A : Set (Piece X)) (B : Set X) : Set (Piece X) :=
  {q ∈ A | (q.2 ∩ B).Nonempty}

private def blocked (A : Set (Piece X)) (p : Piece X) : Prop :=
  ∃ q ∈ hits A p.2, WellOrderingRel q.1 p.1

private def child (A : Set (Piece X)) (P : Set (Set X)) : Set (Piece X) :=
  {p | ∃ q ∈ A, ∃ H ∈ P, (hits A H).Finite ∧ p = (q.1, q.2 ∩ H)}

private def retain (A : Set (Piece X)) (P : Set (Set X)) : Set (Piece X) :=
  {p ∈ child A P | blocked A p}

private theorem parent {A : Set (Piece X)} {P : Set (Set X)} {p : Piece X}
    (hp : p ∈ child A P) :
    ∃ q ∈ A, q.1 = p.1 ∧ p.2 ⊆ q.2 ∧ (hits A p.2).Finite := by
  obtain ⟨q, hq, H, _, hfin, rfl⟩ := hp
  refine ⟨q, hq, rfl, inter_subset_left, hfin.subset ?_⟩
  rintro r ⟨hr, x, hx, _, hxH⟩
  exact ⟨hr, x, hx, hxH⟩

/-- An infinite branch through successive retained families would yield a
branch through the same families with a strictly smaller fixed label. -/
private theorem no_branch (A : ℕ → Set (Piece X))
    (hs : ∀ n, ∃ P, A (n + 1) = retain (A n) P)
    (F : Set X) (B : ℕ → Set X)
    (hb : ∀ n, (F, B n) ∈ A n) (hd : ∀ n, B (n + 1) ⊆ B n) : False := by
  have hp : ∀ n, ∀ p ∈ A (n + 1), blocked (A n) p ∧
      ∃ q ∈ A n, q.1 = p.1 ∧ p.2 ⊆ q.2 ∧ (hits (A n) p.2).Finite := by
    intro n p h
    obtain ⟨P, hP⟩ := hs n
    rw [hP] at h
    exact ⟨h.2, parent h.1⟩
  have hw := IsWellOrder.wf (r := (WellOrderingRel : Set X → Set X → Prop))
  induction F using hw.induction generalizing B with
  | h F ih =>
    let N (n : ℕ) := {q ∈ hits (A n) (B (n + 1)) | WellOrderingRel q.1 F}
    have hn : ∀ n, Nonempty (N n) := by
      intro n
      obtain ⟨q, hq, hqF⟩ := (hp n _ (hb (n + 1))).1
      exact ⟨q, hq, hqF⟩
    have hf : ∀ n, Finite (N n) := by
      intro n
      obtain ⟨q, _, _, _, hfin⟩ := (hp n _ (hb (n + 1))).2
      exact (hfin.subset (show N n ⊆ _ from fun _ h => h.1)).to_subtype
    have hprev : ∀ n, ∀ p : N (n + 1),
        ∃ q : N n, q.val.1 = p.val.1 ∧ p.val.2 ⊆ q.val.2 := by
      intro n p
      obtain ⟨⟨hpA, x, hxp, hxB⟩, hpF⟩ := p.property
      obtain ⟨q, hq, h₁, h₂, _⟩ := (hp n _ hpA).2
      exact ⟨⟨q, ⟨hq, x, h₂ hxp, hd (n + 1) hxB⟩, h₁.symm ▸ hpF⟩, h₁, h₂⟩
    choose prev hprev using hprev
    obtain ⟨f, h⟩ := coherent (α := fun n => N n) prev
    have link (n : ℕ) : (f n).val.1 = (f (n + 1)).val.1 ∧
        (f (n + 1)).val.2 ⊆ (f n).val.2 := by
      rw [← h n]
      exact hprev n _
    have label (n : ℕ) : (f 0).val.1 = (f n).val.1 := by
      induction n with
      | zero => rfl
      | succ n hn => exact hn.trans (link n).1
    refine ih (f 0).val.1 (f 0).property.2 (fun n => (f n).val.2) ?_ fun n => (link n).2
    intro n
    rw [label n]
    exact (f n).property.1.1

variable [TopologicalSpace X]

private def Good (A : Set (Piece X)) : Prop :=
  (∀ p ∈ A, IsClosed p.2 ∧ p.2 ⊆ p.1) ∧ LocallyFinite (fun p : A => p.val.2)

private def Level (P : Set (Set X)) : Prop :=
  (∀ F ∈ P, IsClosed F) ∧ LocallyFinite (fun F : P => F.val)

private theorem Good.sub {A D : Set (Piece X)} (ha : Good A) (h : D ⊆ A) : Good D :=
  ⟨fun _ hp => ha.1 _ (h hp),
    ha.2.comp_injective (g := Set.inclusion h) (Set.inclusion_injective h)⟩

private def start (P : Set (Set X)) : Set (Piece X) := (fun F => (F, F)) '' P

private theorem Level.good_start {P : Set (Set X)} (h : Level P) : Good (start P) := by
  constructor
  · rintro p ⟨F, hF, rfl⟩
    exact ⟨h.1 F hF, Subset.rfl⟩
  let g : P → start P := fun F => ⟨(F.val, F.val), F.val, F.property, rfl⟩
  have hg : Surjective g := by
    rintro ⟨p, F, hF, rfl⟩
    exact ⟨⟨F, hF⟩, rfl⟩
  exact LocallyFinite.of_comp_surjective hg h.2

private theorem Good.good_child {A : Set (Piece X)} {P : Set (Set X)} (ha : Good A)
    (hp : Level P) : Good (child A P) := by
  constructor
  · rintro p ⟨q, hq, H, hH, _, rfl⟩
    exact ⟨(ha.1 q hq).1.inter (hp.1 H hH), inter_subset_left.trans (ha.1 q hq).2⟩
  intro x
  obtain ⟨U, hU, hu⟩ := ha.2 x
  obtain ⟨V, hV, hv⟩ := hp.2 x
  let m : A × P → Piece X := fun z => (z.1.val.1, z.1.val.2 ∩ z.2.val)
  have hm := ((hu.prod hv).image m).preimage
    (Subtype.val_injective (p := fun p => p ∈ child A P)).injOn
  refine ⟨U ∩ V, Filter.inter_mem hU hV, hm.subset ?_⟩
  rintro ⟨p, q, hq, H, hH, _, rfl⟩ ⟨y, ⟨hyq, hyH⟩, hyU, hyV⟩
  exact ⟨⟨⟨q, hq⟩, ⟨H, hH⟩⟩, ⟨⟨y, hyq, hyU⟩, y, hyH, hyV⟩, rfl⟩

private def total (D : Set (Piece X)) : Set X := {x | ∃ p ∈ D, x ∈ p.2}

private theorem Good.closed_total {A : Set (Piece X)} (ha : Good A) :
    IsClosed (total A) := by
  have he : total A = ⋃ p : A, p.val.2 := by
    ext x
    constructor
    · rintro ⟨p, hp, hxp⟩
      exact mem_iUnion.mpr ⟨⟨p, hp⟩, hxp⟩
    · intro h
      obtain ⟨p, hp⟩ := mem_iUnion.mp h
      exact ⟨p.val, p.property, hp⟩
  rw [he]
  exact ha.2.isClosed_iUnion fun p => (ha.1 p.val p.property).1

private theorem Good.finite_hits {A : Set (Piece X)} (ha : Good A)
    (C : Set X) [CountablyCompactSpace C] : (hits A C).Finite := by
  have h := (ha.2.preimage_continuous
    (continuous_subtypeVal : Continuous fun x : C => x.val))
    |>.finite_nonempty_of_countablyCompactSpace
  refine (h.image Subtype.val).subset ?_
  rintro p ⟨hp, x, hxp, hxC⟩
  exact ⟨⟨p, hp⟩, ⟨⟨x, hxC⟩, hxp⟩, rfl⟩

/-- A countably compact set has a neighborhood meeting only finitely many pieces. -/
private theorem Good.neighborhood {A : Set (Piece X)} (ha : Good A)
    (C : Set X) [CountablyCompactSpace C] :
    ∃ U : Set X, IsOpen U ∧ C ⊆ U ∧ (hits A U).Finite := by
  let D := A \ hits A C
  have hd := (ha.sub (show D ⊆ A from sdiff_subset)).closed_total
  refine ⟨(total D)ᶜ, hd.isOpen_compl, ?_, (ha.finite_hits C).subset ?_⟩
  · rintro x hx ⟨p, ⟨hp, h⟩, hxp⟩
    exact h ⟨hp, x, hxp, hx⟩
  · rintro p ⟨hp, x, hxp, hx⟩
    by_contra h
    exact hx ⟨p, ⟨hp, h⟩, hxp⟩

private def release (A : Set (Piece X)) (P : Set (Set X)) : Set (Piece X) :=
  {p ∈ child A P | ¬ blocked A p}

private def group (D : Set (Piece X)) (F : Set X) : Set X :=
  total {p ∈ D | p.1 = F}

private theorem Good.group_subset {D : Set (Piece X)} (hd : Good D) (F : Set X) :
    group D F ⊆ F := by
  rintro x ⟨p, ⟨hp, rfl⟩, hx⟩
  exact (hd.1 p hp).2 hx

omit [TopologicalSpace X] in
private theorem same_label {A : Set (Piece X)} {P : Set (Set X)}
    {p q : Piece X} (hp : p ∈ release A P) (hq : q ∈ release A P)
    {x : X} (hxp : x ∈ p.2) (hxq : x ∈ q.2) : p.1 = q.1 := by
  rcases trichotomous_of WellOrderingRel p.1 q.1 with hl | he | hr
  · obtain ⟨r, hr, e, hpr, _⟩ := parent hp.1
    exact (hq.2 ⟨r, ⟨hr, x, hpr hxp, hxq⟩, e.symm ▸ hl⟩).elim
  · exact he
  · obtain ⟨r, h, e, hqr, _⟩ := parent hq.1
    exact (hp.2 ⟨r, ⟨h, x, hqr hxq, hxp⟩, e.symm ▸ hr⟩).elim

private def output (A : Set (Piece X)) (P : Set (Set X)) : Set (Set X) :=
  range (group (release A P))

private theorem Good.discrete_output {A : Set (Piece X)} {P : Set (Set X)}
    (ha : Good A) (hp : Level P) :
    (∀ F ∈ output A P, IsClosed F) ∧ IsDiscreteFamily (fun F : output A P => F.val) := by
  let D := release A P
  have hd : Good D := (ha.good_child hp).sub fun _ h => h.1
  constructor
  · rintro _ ⟨F, rfl⟩
    exact (hd.sub (show {p ∈ D | p.1 = F} ⊆ D from fun _ h => h.1)).closed_total
  intro x
  let E := {p ∈ D | x ∉ group D p.1}
  have he := (hd.sub (show E ⊆ D from fun _ h => h.1)).closed_total
  have hne : x ∉ total E := by
    rintro ⟨p, ⟨h, hn⟩, hx⟩
    exact hn ⟨p, ⟨h, rfl⟩, hx⟩
  have hit : ∀ F, ((total E)ᶜ ∩ group D F).Nonempty → x ∈ group D F := by
    rintro F ⟨y, hy, p, ⟨h, rfl⟩, hyp⟩
    by_contra hn
    exact hy ⟨p, ⟨h, hn⟩, hyp⟩
  refine ⟨(total E)ᶜ, he.isOpen_compl, hne, ?_⟩
  rintro ⟨_, F, rfl⟩ ⟨_, G, rfl⟩ hF hG
  obtain ⟨p, ⟨hp, ep⟩, hxp⟩ := hit F hF
  obtain ⟨q, ⟨hq, eq⟩, hxq⟩ := hit G hG
  exact Subtype.ext (congrArg (group D)
    (ep.symm.trans ((same_label hp hq hxp hxq).trans eq)))

private def stage (P : ℕ → Set (Set X)) (i : ℕ) : List ℕ → Set (Piece X)
  | [] => start (P i)
  | k :: s => retain (stage P i s) (P k)

private theorem good_stage {P : ℕ → Set (Set X)} (hp : ∀ n, Level (P n))
    (i : ℕ) (s : List ℕ) : Good (stage P i s) := by
  induction s with
  | nil => exact (hp i).good_start
  | cons k s ih =>
    rw [stage]
    exact (ih.good_child (hp k)).sub fun _ h => h.1

private def Approximates (P : ℕ → Set (Set X)) (C : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, ∃ F ∈ P n, C ⊆ F ∧ F ⊆ U

/-- Some output at a finite stage contains the entire member of the cover
and still lies in the original label. -/
private theorem capture {P : ℕ → Set (Set X)} (hp : ∀ n, Level (P n))
    {C : Set X} [CountablyCompactSpace C] (hn : Approximates P C)
    {F : Set X} (i : ℕ) (hf : F ∈ P i) (hc : C ⊆ F) :
    ∃ s k, ∃ G ∈ output (stage P i s) (P k), C ⊆ G ∧ G ⊆ F := by
  by_contra h
  let S := {u : List ℕ × Set X // (F, u.2) ∈ stage P i u.1 ∧ C ⊆ u.2}
  let z : S := ⟨⟨[], F⟩, ⟨F, hf, rfl⟩, hc⟩
  have step : ∀ u : S, ∃ v : S, (∃ k, v.val.1 = k :: u.val.1) ∧ v.val.2 ⊆ u.val.2 := by
    rintro ⟨⟨s, B⟩, hb, hcb⟩
    have ha := good_stage hp i s
    obtain ⟨U, ho, hu, hfin⟩ := ha.neighborhood C
    obtain ⟨k, H, hH, hch, hhu⟩ := hn U ho hu
    have hd : (F, B ∩ H) ∈ child (stage P i s) (P k) := by
      refine ⟨(F, B), hb, H, hH, hfin.subset ?_, rfl⟩
      rintro q ⟨hq, x, hxq, hxH⟩
      exact ⟨hq, x, hxq, hhu hxH⟩
    have hsub : C ⊆ B ∩ H := subset_inter hcb hch
    have hbl : blocked (stage P i s) (F, B ∩ H) := by
      by_contra hnb
      let D := release (stage P i s) (P k)
      have hg : Good D := (ha.good_child (hp k)).sub fun _ e => e.1
      refine h ⟨s, k, group D F, ⟨F, rfl⟩, ?_, hg.group_subset F⟩
      exact fun x hx => ⟨(F, B ∩ H), ⟨⟨hd, hnb⟩, rfl⟩, hsub hx⟩
    have hm : (F, B ∩ H) ∈ stage P i (k :: s) := by
      rw [stage]
      exact ⟨hd, hbl⟩
    exact ⟨⟨⟨k :: s, B ∩ H⟩, hm, hsub⟩, ⟨k, rfl⟩, inter_subset_left⟩
  choose next hnext using step
  let u (n : ℕ) := next^[n] z
  have he (n : ℕ) : u (n + 1) = next (u n) := iterate_succ_apply' next n z
  refine no_branch (fun n => stage P i (u n).val.1) ?_ F
    (fun n => (u n).val.2) (fun n => (u n).property.1) ?_
  · intro n
    obtain ⟨k, hk⟩ := (hnext (u n)).1
    exact ⟨P k, by rw [he, hk, stage]⟩
  · intro n
    rw [he]
    exact (hnext (u n)).2

private theorem refine_network {P : ℕ → Set (Set X)} (hp : ∀ n, Level (P n)) :
    ∃ Q : ℕ → Set (Set X),
      (∀ n, (∀ F ∈ Q n, IsClosed F) ∧ IsDiscreteFamily (fun F : Q n => F.val)) ∧
      ∀ (C : Set X) [CountablyCompactSpace C], Approximates P C → Approximates Q C := by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × List ℕ × ℕ)
  let Q n := output (stage P (e n).1 (e n).2.1) (P (e n).2.2)
  refine ⟨Q, fun n => (good_stage hp _ _).discrete_output (hp _), ?_⟩
  intro C hC hn U ho hu
  obtain ⟨i, F, hF, hCF, hFU⟩ := hn U ho hu
  obtain ⟨s, k, G, hG, hCG, hGF⟩ := capture hp hn i hF hCF
  obtain ⟨n, h⟩ := he (i, s, k)
  exact ⟨n, G, by simpa only [Q, h] using hG, hCG, hGF.trans hFU⟩

/-- TBE-OP-3833. Nagami's locally finite levels can be replaced by discrete
closed levels while keeping the original countably compact cover. -/
public theorem op3833 : Opit2Ch57To70.LinSigmaSpaceHasSigmaDiscreteQuasiModKNetwork := by
  rintro X _ _ ⟨P, hp, 𝒞, hcov, hcompact, hnet⟩
  obtain ⟨Q, hq, href⟩ := refine_network (P := P) hp
  refine ⟨Q, hq, 𝒞, hcov, hcompact, ?_⟩
  intro C hC U ho hu
  have : CountablyCompactSpace C := (hcompact C hC).2
  have hn : Approximates P C := by
    intro V hv he
    obtain ⟨A, ha, hca, hav⟩ := hnet C hC V hv he
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact ⟨n, A, hn, hca, hav⟩
  obtain ⟨n, A, ha, hca, hau⟩ := href C hn U ho hu
  exact ⟨A, mem_iUnion.mpr ⟨n, ha⟩, hca, hau⟩

/-- TBE-OP-4130. This construction applies in particular to Tamano's
formulation for regular T₁ spaces. -/
public theorem op4130 :
    RecentProgress2.TamanoSigmaSpaceSigmaDiscreteClosedNetworkEquivalence := by
  rintro X _ ⟨_, _, 𝒞, P, hcov, hcompact, hp, hnet⟩
  obtain ⟨Q, hq, href⟩ := refine_network (P := P) hp
  refine ⟨𝒞, Q, hcov, hcompact, hq, ?_⟩
  intro C hC
  have : CountablyCompactSpace C := (hcompact C hC).2
  exact href C (hnet C hC)

end TopologyByExample.OpenProblems.Resolved.SigmaNetworks
