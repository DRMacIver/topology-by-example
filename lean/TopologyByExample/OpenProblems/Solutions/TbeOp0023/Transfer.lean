/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.TbeOp0023.LogicRefinement
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.Perfect
public import Mathlib.Basic.Countable.Small

/-!
# Polish permutation actions from countable relational languages

The truth sets of an infinitary formula, one for each tuple of parameters, can all be made
clopen in a finer Polish topology on the space of structures. The relabelling action remains
jointly continuous. We prove this by giving the atomic cases and closure operations on
families of predicates, independently of a choice of syntax for infinitary formulas.

For a sentence, restrict this action to the clopen space of models. A Cantor family meeting
each orbit at most once would project to an uncountable compact set of pairwise
nonisomorphic structures in the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.LogicRefinement TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0023

attribute [local instance] sInfinityTop

variable {R : ℕ → Type 1} {n k : ℕ}

/-- Coordinates are relation symbols together with tuples of the appropriate arity. -/
abbrev Query (R : ℕ → Type 1) := Σ r : (Σ k, R k), (Fin r.1 → ℕ)

/-- The space of relation tables with domain the natural numbers. -/
abbrev Tables (R : ℕ → Type 1) := Query R → Bool

/-- Relabel a structure by a permutation of its domain. -/
def relabel (g : Equiv.Perm ℕ) (c : Tables R) : Tables R :=
  fun q => c ⟨q.1, g.symm ∘ q.2⟩

theorem relabel_one (c : Tables R) : relabel 1 c = c := rfl

theorem relabel_mul (g h : Equiv.Perm ℕ) (c : Tables R) :
    relabel (g * h) c = relabel g (relabel h c) := rfl

private theorem tuple_locally_constant (g : Equiv.Perm ℕ) (a : Fin n → ℕ) :
    ∀ᶠ h : Equiv.Perm ℕ in 𝓝 g, h.symm ∘ a = g.symm ∘ a := by
  have hc : Continuous (fun h : Equiv.Perm ℕ => (h : ℕ → ℕ)) := continuous_induced_dom
  refine Eventually.mono ((eventually_all
    (p := fun i (h : Equiv.Perm ℕ) => h (g.symm (a i)) = a i)).mpr ?_) ?_
  swap
  · intro h hh
    exact funext fun i => h.symm_apply_eq.mpr (hh i).symm
  intro i
  have he := (continuous_apply (g.symm (a i))).comp hc
  exact he.continuousAt.preimage_mem_nhds ((isOpen_discrete {a i}).mem_nhds
    (g.apply_symm_apply (a i)))

theorem joint_relabel : Joint (relabel (R := R)) inferInstance := by
  apply continuous_pi
  rintro ⟨r, a⟩
  apply continuous_iff_continuousAt.mpr
  rintro ⟨g, c⟩
  have he : Continuous (fun p : Equiv.Perm ℕ × Tables R => p.2 ⟨r, g.symm ∘ a⟩) :=
    (continuous_apply _).comp continuous_snd
  apply he.continuousAt.congr_of_eventuallyEq
  filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds
    (tuple_locally_constant g a)] with ⟨h, d⟩ hh
  change h.symm ∘ a = g.symm ∘ a at hh
  change d ⟨r, h.symm ∘ a⟩ = d ⟨r, g.symm ∘ a⟩
  rw [hh]

/-- Relabelling exactly captures isomorphism by a permutation preserving relation values. -/
theorem orbit_iff (c d : Tables R) :
    (∃ g : Equiv.Perm ℕ, relabel g c = d) ↔
      ∃ e : ℕ ≃ ℕ, ∀ k (r : R k) (a : Fin k → ℕ),
        c ⟨⟨k, r⟩, a⟩ = d ⟨⟨k, r⟩, e ∘ a⟩ := by
  constructor
  · rintro ⟨e, rfl⟩
    exact ⟨e, fun k r a => by simp [relabel, comp_def]⟩
  · rintro ⟨e, he⟩
    refine ⟨e, ?_⟩
    funext q
    rcases q with ⟨⟨k, r⟩, a⟩
    simpa [relabel, comp_def] using he k r (e.symm ∘ a)

variable [Countable (Σ k, R k)]

private theorem tables_polish : PolishSpace (Tables R) := by
  constructor

/-- A family of truth sets for finite tuples transforms by inverse substitution and admits
a common finer Polish topology making every truth set clopen and relabelling continuous. -/
structure Admissible (P : (Fin n → ℕ) → Tables R → Prop) : Prop where
  /-- Relabelling is equivalent to moving the parameters. -/
  equivariant : ∀ (g : Equiv.Perm ℕ) a c, P a (relabel g c) ↔ P (g.symm ∘ a) c
  /-- The equivariant Polish refinement. -/
  refinement : ∃ u : TopologicalSpace (Tables R),
    u ≤ Pi.topologicalSpace ∧
    @PolishSpace (Tables R) u ∧ Joint relabel u ∧ ∀ a, @IsClopen _ u {c | P a c}

namespace Admissible

variable {P Q : (Fin n → ℕ) → Tables R → Prop}

theorem falsum : Admissible (fun (_ : Fin n → ℕ) (_ : Tables R) => False) := by
  exact ⟨fun _ _ _ => Iff.rfl, _, le_rfl, tables_polish, joint_relabel,
    fun _ => isClopen_empty⟩

theorem equal (i j : Fin n) :
    Admissible (fun (a : Fin n → ℕ) (_ : Tables R) => a i = a j) := by
  refine ⟨fun g a _ => g.symm.injective.eq_iff.symm, _, le_rfl, tables_polish,
    joint_relabel, fun a => ?_⟩
  by_cases h : a i = a j <;> simp [h, isClopen_univ, isClopen_empty]

theorem rel (r : R k) (args : Fin k → Fin n) :
    Admissible (fun (a : Fin n → ℕ) (c : Tables R) => c ⟨⟨k, r⟩, a ∘ args⟩ = true) := by
  exact ⟨fun _ _ _ => Iff.rfl, _, le_rfl, tables_polish, joint_relabel, fun a =>
    (isClopen_discrete {true}).preimage
      (continuous_apply (A := fun _ : Query R => Bool) ⟨⟨k, r⟩, a ∘ args⟩)⟩

omit [Countable (Σ k, R k)] in
theorem neg (h : Admissible P) : Admissible (fun a c => ¬ P a c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := h.refinement
  exact ⟨fun g a c => not_congr (h.equivariant g a c), u, hu, hp, ha,
    fun a => (hc a).compl⟩

private theorem common {I : Type} [Countable I]
    {F : I → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    ∃ u : TopologicalSpace (Tables R), u ≤ Pi.topologicalSpace ∧
      @PolishSpace (Tables R) u ∧ Joint relabel u ∧ ∀ i a, @IsClopen _ u {c | F i a c} := by
  have := tables_polish (R := R)
  choose u hu hp ha hc using fun i => (h i).refinement
  obtain ⟨v, hv, hpol, hact, hle⟩ := combine joint_relabel u hu hp ha
  exact ⟨v, hv, hpol, hact, fun i a =>
    ⟨(hc i a).1.mono (hle i), (hc i a).2.mono (hle i)⟩⟩

theorem imp (hp : Admissible P) (hq : Admissible Q) :
    Admissible (fun a c => P a c → Q a c) := by
  let F := fun b : Bool => if b then Q else P
  have hf : ∀ i, Admissible (F i) := Bool.forall_bool.mpr ⟨hp, hq⟩
  obtain ⟨u, hu, hpol, ha, hc⟩ := common hf
  refine ⟨fun g a c => imp_congr (hp.equivariant g a c) (hq.equivariant g a c),
    u, hu, hpol, ha, fun a => ?_⟩
  rw [show {c | P a c → Q a c} = {c | P a c}ᶜ ∪ {c | Q a c} by
    ext c
    simp [imp_iff_not_or]]
  exact (hc false a).compl.union (hc true a)

omit [Countable (Σ k, R k)] in
private theorem of_closed
    (he : ∀ (g : Equiv.Perm ℕ) a c, P a (relabel g c) ↔ P (g.symm ∘ a) c)
    {u : TopologicalSpace (Tables R)} (hu : u ≤ Pi.topologicalSpace)
    (hp : @PolishSpace (Tables R) u) (ha : Joint relabel u)
    (hc : ∀ a, @IsClosed _ u {c | P a c}) : Admissible P := by
  obtain ⟨v, hv, hpol, hact, hcl⟩ :=
    refineClosed (t := u) _ hc ha (fun g a => g.symm ∘ a) tuple_locally_constant he
  exact ⟨he, v, hv.trans hu, hpol, hact, hcl⟩

omit [Countable (Σ k, R k)] in
theorem all {F : (Fin (n + 1) → ℕ) → Tables R → Prop} (h : Admissible F) :
    Admissible (fun a c => ∀ m : ℕ, F (Fin.snoc a m) c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := h.refinement
  refine of_closed ?_ hu hp ha ?_
  · intro g a c
    apply g.symm.forall_congr
    intro m
    rw [h.equivariant, Fin.comp_snoc]
  · intro a
    rw [ofPred_forall]
    exact isClosed_iInter fun m => (hc (Fin.snoc a m)).1

theorem iInf {F : ℕ → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    Admissible (fun a c => ∀ i, F i a c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := common h
  refine of_closed (fun g a c => forall_congr' fun i => (h i).equivariant g a c) hu hp ha ?_
  intro a
  rw [ofPred_forall]
  exact isClosed_iInter fun i => (hc i a).1

theorem iSup {F : ℕ → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    Admissible (fun a c => ∃ i, F i a c) := by
  simpa only [not_forall, not_not] using (iInf (fun i => (h i).neg)).neg

end Admissible

private theorem cantor_uncountable : Uncountable (ℕ → Bool) := by
  rw [uncountable_iff_forall_not_surjective]
  intro f hf
  obtain ⟨n, hn⟩ := hf fun m => !(f m m)
  have h := congrFun hn n
  simp at h

private theorem no_cantor {P : Tables R → Prop}
    (thin : ¬ ∃ D : Set (Tables R), D.Nonempty ∧ Perfect D ∧ (∀ c ∈ D, P c) ∧
      ∀ c ∈ D, ∀ d ∈ D, c ≠ d → ¬ ∃ g : Equiv.Perm ℕ, relabel g c = d)
    (f : (ℕ → Bool) → Tables R) (hc : Continuous f) (hm : ∀ a, P (f a))
    (ht : ∀ a b, a ≠ b → ¬ ∃ g : Equiv.Perm ℕ, relabel g (f a) = f b) : False := by
  have hi : Injective f := by
    intro a b hab
    by_contra h
    exact ht a b h ⟨1, hab⟩
  have hunc : ¬ (range f).Countable := by
    intro h
    have := cantor_uncountable
    exact not_countable_univ (by simpa using h.preimage hi)
  obtain ⟨D, hp, hn, hd⟩ := exists_perfect_nonempty_of_isClosed_of_not_countable
    (isCompact_range hc).isClosed hunc
  refine thin ⟨D, hn, hp, ?_, ?_⟩
  · intro c h
    obtain ⟨a, rfl⟩ := hd h
    exact hm a
  · intro c hc d hd' hcd
    obtain ⟨a, rfl⟩ := hd hc
    obtain ⟨b, rfl⟩ := hd hd'
    exact ht a b (fun h => hcd (congrArg f h))

/-- An uncountable thin class of models of a sentence gives a counterexample to the
topological Vaught conjecture for the infinite symmetric group. -/
theorem not_vaught_of_thin {F : (Fin 0 → ℕ) → Tables R → Prop} (hf : Admissible F)
    (s : Setoid {c : Tables R // F Fin.elim0 c})
    (hs : ∀ c d, (∃ g : Equiv.Perm ℕ, relabel g c.val = d.val) → s.r c d)
    (hu : ¬ Countable (Quotient s))
    (thin : ¬ ∃ D : Set (Tables R), D.Nonempty ∧ Perfect D ∧ (∀ c ∈ D, F Fin.elim0 c) ∧
      ∀ c ∈ D, ∀ d ∈ D, c ≠ d → ¬ ∃ g : Equiv.Perm ℕ, relabel g c = d) :
    ¬ TopologicalVaughtConjectureSInfinity := by
  intro h
  obtain ⟨u, hle, hp, ha, hc⟩ := hf.refinement
  have hweak : Continuous[u, Pi.topologicalSpace] (id : Tables R → Tables R) :=
    continuous_id_iff_le.mpr hle
  let := u
  let Y := {c : Tables R // F Fin.elim0 c}
  have hY : PolishSpace Y := (hc Fin.elim0).1.polishSpace
  let e : Shrink.{0} Y ≃ₜ Y := (Shrink.homeomorph.{0} Y).symm
  have hX : PolishSpace (Shrink.{0} Y) := e.isClosedEmbedding.polishSpace
  have hstable (g : Equiv.Perm ℕ) (y : Y) : F Fin.elim0 (relabel g y.val) := by
    rw [hf.equivariant, Subsingleton.elim (g.symm ∘ Fin.elim0) (Fin.elim0 : Fin 0 → ℕ)]
    exact y.property
  let act := fun (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) =>
    e.symm ⟨relabel g (e x).val, hstable g (e x)⟩
  have hact (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) :
      (e (act g x)).val = relabel g (e x).val := by simp [act]
  have action : IsContinuousGroupAction act := by
    refine ⟨?_, ?_, ?_⟩
    · have hr : Continuous (uncurry (relabel (R := R))) := ha
      have hy : Continuous (fun x : Shrink.{0} Y => (e x).val) :=
        continuous_subtypeVal.comp e.continuous
      exact e.symm.continuous.comp ((hr.comp
        (continuous_fst.prodMk (hy.comp continuous_snd))).subtype_mk fun p =>
          hstable p.1 (e p.2))
    · intro x
      exact e.injective (Subtype.ext ((hact 1 x).trans (relabel_one _)))
    · intro g k x
      apply e.injective
      apply Subtype.ext
      rw [hact, hact, hact, relabel_mul]
  rcases h _ act hX action with ⟨C, hC, hmeet⟩ | ⟨f, hcf, ht⟩
  · have := hC.to_subtype
    apply hu
    apply Surjective.countable (f := fun c : C => Quotient.mk s (e c.val))
    intro q
    obtain ⟨y, rfl⟩ := Quotient.mk_surjective q
    obtain ⟨c, hc, g, hg⟩ := hmeet (e.symm y)
    refine ⟨⟨c, hc⟩, Eq.symm (Quotient.sound (hs y (e c) ⟨g, ?_⟩))⟩
    rw [← hg, hact, e.apply_symm_apply]
  · apply no_cantor thin (fun a => (e (f a)).val)
      (@Continuous.comp _ _ _ _ u Pi.topologicalSpace _ _ hweak
        (continuous_subtypeVal.comp (e.continuous.comp hcf)))
      (fun a => (e (f a)).property)
    rintro a b hab ⟨g, hg⟩
    exact ht a b hab ⟨g, e.injective (Subtype.ext ((hact g _).trans hg))⟩

end TopologyByExample.TierS.Op0023
