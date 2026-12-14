/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactTopology
public import TopologyByExample.Spaces.ContactRigidity
public import TopologyByExample.Spaces.ContactPaint
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# A connected Hausdorff space with a prescribed translation action

The contact relation can be read from the topology. Thus every homeomorphism
preserves the graph, hence acts by a simultaneous translation of its three layers.
The marker at the identity isolates each translation in the compact-open topology.

The action and discreteness were separated by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open V HomeoGroups
open Incidence (Model)

variable {M : Model} {A : Type}

/-- A topology realizing the translation action on the contact graph. -/
structure Realized (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop where
  haus : T2Space (V M A)
  conn : PreconnectedSpace (V M A)
  move : ∀ g : M.G, ∃ e : V M A ≃ₜ V M A, ∀ x, e x = shift g x
  only : ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x

/-- Contact is detected by intersection of neighbourhood closures. -/
@[expose] def Detects (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop :=
  ∀ x y : V M A, Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
    (closure U ∩ closure W).Nonempty

theorem Detects.connected [TopologicalSpace (V M A)] (h : Detects M A) :
    PreconnectedSpace (V M A) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  have imp (x y : V M A) (hxy : Touch x y) (hx : x ∈ U) : y ∈ U := by
    by_contra hy
    have hi := (h x y).mp hxy U Uᶜ hu.isOpen hu.isClosed.isOpen_compl hx hy
    rw [hu.isClosed.closure_eq, hu.isOpen.isClosed_compl.closure_eq, inter_compl_self] at hi
    exact not_nonempty_empty hi
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  exact (constant_of_touch (P := (· ∈ U))
    (fun a b h ↦ ⟨imp a b h, imp b a (symm h)⟩) x y).mp hx

theorem Detects.translations [TopologicalSpace (V M A)] [Subsingleton A] (hd : Detects M A) :
    ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x := by
  have fwd (e : V M A ≃ₜ V M A) (x y) (h : Touch x y) : Touch (e x) (e y) := by
    apply (hd _ _).mpr
    intro U W hu hw hx hy
    obtain ⟨z, hz, hz'⟩ := (hd _ _).mp h _ _
      (hu.preimage e.continuous) (hw.preimage e.continuous) hx hy
    rw [← e.preimage_closure] at hz hz'
    exact ⟨e z, hz, hz'⟩
  intro e
  apply rigid e.toEquiv
  intro x y
  refine ⟨fun h ↦ ?_, fwd e _ _⟩
  change Touch (e x) (e y) at h
  simpa using fwd e.symm _ _ h

/-- The finite tests realize the translation action. -/
theorem realize (P : Paint M A) [Subsingleton A] : @Realized M A P.topology := by
  let := P.topology
  have h : Detects M A := P.touch_iff
  exact ⟨P.t2, h.connected, fun g ↦ ⟨P.shiftHomeomorph g, fun _ ↦ rfl⟩, h.translations⟩

/-- The open marker test on a single point isolates each translation. -/
theorem Paint.discrete (P : Paint M A) [Subsingleton A] (hP : P.Marked) :
    letI := P.topology
    @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A)) := by
  let := P.topology
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro f
  let U := {x | P.c x ⊆ {3}}
  let x : V M A := pt 1
  have he : {f} = {e : V M A ≃ₜ V M A | MapsTo e {x} (f.symm ⁻¹' U)} := by
    ext e
    constructor
    · rintro rfl y rfl
      change P.c (e.symm (e x)) ⊆ {3}
      rw [Homeomorph.symm_apply_apply, show P.c x = {3} from hP.2]
    intro h
    obtain ⟨g, hg⟩ := (realize P).only (e.trans f.symm)
    have hs : P.c ((e.trans f.symm) x) ⊆ {3} := h (mem_singleton x)
    rw [hg, show shift g x = pt g from congrArg pt (mul_one g)] at hs
    obtain ⟨i, hi⟩ := (P.valid.legal (pt g)).1
    obtain rfl := mem_singleton_iff.mp (hs hi)
    have hg1 := (hP.1 g).mp hi
    subst g
    apply Homeomorph.ext
    intro z
    exact f.symm_apply_eq.mp ((hg z).trans (shift_one z))
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
    (P.isOpen_marker.preimage f.symm.continuous)).preimage continuous_induced_dom

namespace Realized

variable [TopologicalSpace (V M A)] (r : Realized M A)

omit [TopologicalSpace (V M A)] in
private theorem at_one {g h : M.G} (he : ∀ x : V M A, shift g x = shift h x) : g = h := by
  simpa [shift] using he (pt 1)

private theorem iter (e : V M A ≃ₜ V M A) (g : M.G) (h : ∀ x, e x = shift g x)
    (n : ℕ) (x : V M A) : (e : V M A → V M A)^[n] x = shift (g ^ n) x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', ih, h, pow_succ', shift_mul]

include r

theorem countable : CountableHomeomorphismGroup (V M A) := by
  choose e he using r.move
  refine ⟨Function.Surjective.countable (f := e) ?_⟩
  intro f
  obtain ⟨g, hg⟩ := r.only f
  exact ⟨g, Homeomorph.ext fun x ↦ (he g x).trans (hg x).symm⟩

theorem orbits [Subsingleton A] : FinitelyManyOrbitsSpace (V M A) := by
  let S := ({pt 1, block 1, leaf 1} : Set (V M A)) ∪ range apex
  have hf : S.Finite := (((finite_singleton _).insert _).insert _).union (finite_range _)
  have : Finite S := hf.to_subtype
  refine ⟨Finite.of_surjective (fun x : S ↦ Quotient.mk (homeoOrbitSetoid _) x.val) ?_⟩
  rintro ⟨x⟩
  suffices ∃ y ∈ S, ∃ g, shift g y = x by
    obtain ⟨y, hy, g, hg⟩ := this
    obtain ⟨e, he⟩ := r.move g
    exact ⟨⟨y, hy⟩, Quotient.sound ⟨e, (he y).trans hg⟩⟩
  cases x with
  | pt a => exact ⟨pt 1, by simp [S], a, by simp [shift]⟩
  | block a => exact ⟨block 1, by simp [S], a, by simp [shift]⟩
  | leaf a => exact ⟨leaf 1, by simp [S], a, by simp [shift]⟩
  | apex a => exact ⟨apex a, Or.inr (mem_range_self a), 1, rfl⟩

theorem not_open : ¬OpenOrbitsSpace (V M A) := by
  intro h
  have := r.conn
  have : HomogeneousSpace (V M A) := openOrbits_connected_homogeneous
  obtain ⟨e, he⟩ := HomogeneousSpace.out (pt 1 : V M A) (leaf 1)
  obtain ⟨g, hg⟩ := r.only e
  rw [hg, shift] at he
  cases he

omit r in
theorem cog (disc : @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A))) :
    CompactOpenHomeoGroup (V M A) := by
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  have : DiscreteTopology (V M A ≃ₜ V M A) := disc
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

theorem abelian (hc : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup (V M A) := by
  constructor
  intro e f
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨h, hh⟩ := r.only f
  apply Homeomorph.ext
  intro x
  change f (e x) = e (f x)
  rw [hh, hg, hg, hh, ← shift_mul, ← shift_mul, hc]

theorem nonabelian (hn : ∃ a b : M.G, a * b ≠ b * a) :
    ¬AbelianHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, k, hne⟩ := hn
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨f, hf⟩ := r.move k
  apply hne
  apply at_one (A := A)
  intro x
  have hx : e (f x) = f (e x) := DFunLike.congr_fun (h.out f e) x
  rwa [he, hf, hf, he, ← shift_mul, ← shift_mul] at hx

theorem torsion (ht : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (V M A) := by
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨n, hn, h⟩ := ht g
  exact ⟨n, hn, funext fun x ↦ by rw [iter e g hg, h, shift_one]; rfl⟩

theorem nontorsion (ht : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬TorsionHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, hg⟩ := ht
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨n, hn, hpow⟩ := h.out e
  apply hg n hn
  apply at_one (A := A)
  intro x
  rw [← iter e g he, hpow, shift_one, id_eq]

theorem fixed [Nonempty A] : HomeomorphismFixedPointProperty (V M A) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  exact ⟨apex a, hg _⟩

theorem free [IsEmpty A] : ¬HomeomorphismFixedPointProperty (V M A) := by
  intro h
  obtain ⟨g, hn⟩ := exists_ne (1 : M.G)
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨x, hx⟩ := h.out e
  rw [he] at hx
  cases x with
  | apex a => exact isEmptyElim a
  | _ => simp [shift, hn] at hx

end Realized

end TopologyByExample.Spaces.ContactGraph
