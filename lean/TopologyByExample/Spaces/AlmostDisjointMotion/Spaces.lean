/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.CommutingInvolutions
public import TopologyByExample.Spaces.AlmostDisjointMotion.FilterInversion
import TopologyByExample.Spaces.AlmostDisjointMotion.InfiniteProducts
import TopologyByExample.Theorems.PrespectralHomeomorphisms
import Mathlib.Tactic

/-!
# The almost disjoint motion spaces

A countable set carries an action of a locally finite group. There are three cases: the limit group
of the construction that starts with one point, the limit group of the construction that starts with
two points, which contains an involution without fixed points, and the kernel of the first
retraction of the latter. We choose an
almost disjoint system and a reserved set. The permutations preserving the system are either given
by group elements or are limits of group elements that include the infinite products of commuting
involutions. Finally a filter decides which subsets of the reserved set are closed. These choices
give twelve spaces, and each property of a space is proved here from the choices it depends on.

The argument adapts parts of `MotionFrame` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

open Schedules Reserve

/-- The filters deciding which subsets of the reserved set are closed: none but the empty set, the
sets avoided by a free ultrafilter, or all subsets. -/
inductive ReserveFilter
  /-- Only the empty subset is added. -/
  | trivial
  /-- The subsets whose images under the first finite group avoid a free ultrafilter are added. -/
  | ultrafilter
  /-- All subsets are added. -/
  | all

/-- A frame realises all prescribed stabilisers, so in particular those inside the kernel of the
first retraction. -/
def Frame.toRelative {G X : Type} [Group G] [MulAction G X] (Φ : Frame G X) : Relative G X where
  lev := Φ.lev
  ret := Φ.ret
  mono := Φ.mono
  fin := Φ.fin
  exh := Φ.exh
  ret_mem := Φ.ret_mem
  ret_eq := Φ.ret_eq
  ret_ret := Φ.ret_ret
  rich n H h _ := Φ.rich n H h
  swap := Φ.swap

/-- A group acting on a countable set with finite levels, retractions and motions. -/
structure Motions where
  /-- The group. -/
  G : Type
  /-- The set. -/
  X : Type
  /-- The group structure. -/
  group : Group G
  /-- The action. -/
  action : MulAction G X
  countable : Countable X
  /-- The levels, retractions and motions. -/
  frame : Relative G X

attribute [instance] Motions.group Motions.action Motions.countable

/-- If `free` holds, the limit group of the construction that starts with two points. Otherwise the
limit group of the construction that starts with one point or, if infinite products are used, the
kernel of the first retraction of the group in the first case. -/
def motions : (free many : Bool) → Motions
  | true, _ => ⟨Marked.Lim, Marked.Points, inferInstance, inferInstance, inferInstance,
      Marked.frame⟩
  | false, false => ⟨Lim, Points, inferInstance, inferInstance, inferInstance, frame.toRelative⟩
  | false, true => ⟨(Marked.frame.ret 0).ker, Marked.Points, inferInstance, inferInstance,
      inferInstance, Many.core Marked.frame⟩

/-- The set on which the group acts. -/
abbrev Carrier (free many : Bool) : Type := (motions free many).X

private theorem extra (free : Bool) : Extra (motions free true).frame := by
  cases free
  · have h := Many.core_extra Marked.extra
    exact h
  · exact Marked.extra

/-- A system and a reserved set of the kind described by `many`. -/
structure Chosen (free many : Bool) (𝒟 : Set (Set (Carrier free many)))
    (E : Set (Carrier free many)) : Prop where
  /-- There are motions, and the reserved set is compatible with them. -/
  protected' : Protected (motions free many).frame 𝒟 E
  /-- Permutations preserving the system have finite order. -/
  torsion : ∀ k : Equiv.Perm (Carrier free many), (∀ D ∈ 𝒟, k '' D ∈ 𝒟) →
    ∃ n : ℕ, 0 < n ∧ (k : Carrier free many → Carrier free many)^[n] = id
  /-- In the kernel of the first retraction they have fixed points. -/
  fixed : free = false → ∀ k : Equiv.Perm (Carrier free many), (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → ∃ x, k x = x
  /-- Without infinite products they are given by the group. -/
  rigid : many = false → Rigid (motions free many).G 𝒟
  /-- With infinite products there are uncountably many homeomorphisms. -/
  many : many = true → ∀ F, Invariant (motions free many).frame F →
    ∀ [t : TopologicalSpace (Carrier free many)], t = motionTopology 𝒟 E F →
      ¬CountableHomeomorphismGroup (Carrier free many)

private theorem first_trivial :
    (many : Bool) → (g : (motions false many).G) → (motions false many).frame.ret 0 g = 1
  | false, g => frame_ret_zero g
  | true, g => Many.core_zero Marked.frame g

/-- Elements of the group have finite order. -/
private theorem group_torsion {G X : Type} [Group G] [MulAction G X] (Φ : Relative G X) (g : G) :
    ∃ n : ℕ, 0 < n ∧ (fun x : X ↦ g • x)^[n] = id := by
  obtain ⟨n, hn⟩ := Φ.exh g
  have hfin : Finite (Φ.lev n) := (Φ.fin n).to_subtype
  obtain ⟨m, hm, h1⟩ := (isOfFinOrder_of_finite (⟨g, hn⟩ : Φ.lev n)).exists_pow_eq_one
  refine ⟨m, hm, funext fun p ↦ ?_⟩
  rw [smul_iterate_apply, show g ^ m = 1 from congrArg Subtype.val h1, one_smul]
  rfl

theorem exists_chosen (free many : Bool) : ∃ 𝒟 E, Chosen free many 𝒟 E := by
  cases many
  case false =>
    obtain ⟨𝒟, E, H, hr⟩ := protected_system (motions free false).frame
    refine ⟨𝒟, E, H, fun k hk ↦ ?_, ?_, fun _ ↦ hr, fun h ↦ absurd h Bool.false_ne_true⟩
    · obtain ⟨g, hg⟩ := hr k hk
      rw [show (k : Carrier free false → Carrier free false) = (g • ·) from funext hg]
      exact group_torsion (motions free false).frame g
    · rintro rfl k hk
      obtain ⟨g, hg⟩ := hr k hk
      obtain ⟨n, hn⟩ := (motions false false).frame.exh g
      obtain ⟨x, -, hx⟩ := (motions false false).frame.rich n _ le_rfl (fun g _ ↦ first_trivial
        false g) ∅
        finite_empty
      exact ⟨x, (hg x).trans ((hx g hn).2 hn)⟩
  case true =>
    obtain ⟨P, s, hs, hn⟩ := planWith (motions free true).frame (· ≠ 1) (extra free)
    obtain ⟨𝒟, E, H, he, hd, hper⟩ := Many.system hs
    refine ⟨𝒟, E, H, fun k hk ↦ Many.torsion hs (hper k hk), ?_,
      fun h ↦ absurd h.symm Bool.false_ne_true, fun _ F hi t ht ↦ ?_⟩
    · rintro rfl k hk
      exact Many.fixed hs (first_trivial true) (hper k hk)
    · exact Many.uncountable hs hn H he hd ht hi

/-- The almost disjoint system. -/
def system (free many : Bool) : Set (Set (Carrier free many)) := (exists_chosen free many).choose

/-- The reserved set. -/
def reserve (free many : Bool) : Set (Carrier free many) :=
  (exists_chosen free many).choose_spec.choose

/-- The properties of the chosen system and reserved set. -/
theorem chosen (free many : Bool) : Chosen free many (system free many) (reserve free many) :=
  (exists_chosen free many).choose_spec.choose_spec

/-- The properties of the levels, the retractions and the motions. The first retraction is trivial
if `free` fails, and otherwise the first finite group contains an element without fixed points. -/
theorem motions_properties (free many : Bool) :
    (∀ (n : ℕ) (H : Subgroup (motions free many).G), H ≤ (motions free many).frame.lev n →
      H ≤ ((motions free many).frame.ret 0).ker → ∀ E : Set (Carrier free many), E.Finite →
        ∃ y ∉ E, ∀ g ∈ (motions free many).frame.lev n, g • y = y ↔ g ∈ H) ∧
    (∀ E : Set (Carrier free many), E.Finite → ∀ a ∉ E, ∀ b ∉ E, ∀ n,
      ∃ t, (motions free many).frame.ret n t = 1 ∧ (∀ x ∈ E, t • x = x) ∧ t • a = b) ∧
    (many = true → ∀ n (E : Set (Carrier free many)), E.Finite → ∃ s : (motions free many).G,
      (motions free many).frame.ret n s = 1 ∧ s ≠ 1 ∧ s * s = 1 ∧
        (∀ g ∈ (motions free many).frame.lev n, Commute s g) ∧ ∀ x ∈ E, s • x = x) ∧
    (free = false → ∀ g, (motions free many).frame.ret 0 g = 1) ∧
    (free = true → ∃ g ∈ (motions free many).frame.lev 0, ∀ x : Carrier free many, g • x ≠ x) := by
  refine ⟨(motions free many).frame.rich, (motions free many).frame.swap, ?_, ?_, ?_⟩
  · rintro rfl
    exact extra free
  · rintro rfl
    exact first_trivial many
  · rintro rfl
    exact ⟨Marked.flip, show Marked.flip ∈ Marked.lev 0 from Marked.follows_cut _ _, Marked.free⟩

/-- The properties of the chosen system and reserved set, apart from those of infinite products. -/
theorem system_properties (free many : Bool) :
    Protected (motions free many).frame (system free many) (reserve free many) ∧
    (∀ C, Small (system free many) C → ∃ x ∉ C, x ∉ reserve free many) ∧
    (∀ k : Equiv.Perm (Carrier free many), (∀ D ∈ system free many, k '' D ∈ system free many) →
      ∃ n : ℕ, 0 < n ∧ (k : Carrier free many → Carrier free many)^[n] = id) ∧
    (free = false → ∀ k : Equiv.Perm (Carrier free many),
      (∀ D ∈ system free many, k '' D ∈ system free many) → ∃ x, k x = x) ∧
    (many = false → Rigid (motions free many).G (system free many)) :=
  ⟨(chosen free many).protected', fun _ ↦ outside (chosen free many).protected',
    (chosen free many).torsion, (chosen free many).fixed, (chosen free many).rigid⟩

/-- The filter on the limit set. -/
def reserveFilter (free many : Bool) : ReserveFilter → Filter (Carrier free many)
  | .trivial => ⊤
  | .ultrafilter => (filter_exists (chosen free many).protected').choose
  | .all => ⊥

theorem invariant (free many : Bool) (k : ReserveFilter) :
    Invariant (motions free many).frame (reserveFilter free many k) := by
  cases k
  · intro g _ A hA
    rw [show A = univ from mem_top.1 hA]
    exact univ_mem
  · exact (filter_exists (chosen free many).protected').choose_spec.2.2.2.1
  · exact fun _ _ _ _ ↦ mem_bot

/-- The topology given by the chosen system, reserved set and filter. -/
@[instance_reducible]
def chosenTopology (free many : Bool) (k : ReserveFilter) : TopologicalSpace (Carrier free many) :=
  motionTopology (system free many) (reserve free many) (reserveFilter free many k)

/-- The almost disjoint motion spaces: the limit set with the topology given by the chosen system,
reserved set and filter. -/
def MotionSpace (free many : Bool) (_k : ReserveFilter) : Type := Carrier free many

variable (free many : Bool) (k : ReserveFilter)

instance : TopologicalSpace (MotionSpace free many k) :=
  chosenTopology free many k

instance : Countable (MotionSpace free many k) := inferInstanceAs (Countable (Carrier free many))

namespace MotionSpace

variable {free many k}

private theorem preserves (f : MotionSpace free many k ≃ₜ MotionSpace free many k) :
    ∀ D ∈ system free many, f.toEquiv '' D ∈ system free many :=
  fun _ hD ↦ image_member (t := chosenTopology free many _) (chosen free many).protected' rfl f hD

instance t1Space : T1Space (MotionSpace free many k) :=
  ⟨fun x ↦ closed_old (t := chosenTopology free many _) rfl
    (small_of_finite _ (finite_singleton x))⟩

theorem not_t2Space : ¬T2Space (MotionSpace free many k) :=
  not_t2 (t := chosenTopology free many _) (chosen free many).protected' rfl

instance stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace (MotionSpace free many k) :=
  two_transitive (t := chosenTopology free many _) (chosen free many).protected' rfl
    (invariant free many k)

instance stronglyLocallyHomogeneousSpace :
    StronglyLocallyHomogeneousSpace (MotionSpace free many k) :=
  slh (t := chosenTopology free many _) (chosen free many).protected' rfl
    (invariant free many k)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace (MotionSpace free many k) :=
  not_cdh (t := chosenTopology free many _) (chosen free many).protected' rfl

instance torsionHomeomorphismGroup : TorsionHomeomorphismGroup (MotionSpace free many k) :=
  ⟨fun f ↦ (chosen free many).torsion f.toEquiv (preserves f)⟩

/-- Without infinite products the homeomorphism group is the countable group of motions. -/
theorem countableHomeomorphismGroup (h : many = false) :
    CountableHomeomorphismGroup (MotionSpace free many k) :=
  countable_group (t := chosenTopology free many _) (chosen free many).protected' rfl
    ((chosen free many).rigid h)

/-- The infinite products of commuting involutions are uncountably many homeomorphisms. -/
theorem not_countableHomeomorphismGroup (h : many = true) :
    ¬CountableHomeomorphismGroup (MotionSpace free many k) :=
  (chosen free many).many h _ (invariant free many k) (t := chosenTopology free many k) rfl

theorem homeomorphismFixedPointProperty (h : free = false) :
    HomeomorphismFixedPointProperty (MotionSpace free many k) :=
  ⟨fun f ↦ (chosen free many).fixed h f.toEquiv (preserves f)⟩

theorem not_homeomorphismFixedPointProperty (h : free = true) :
    ¬HomeomorphismFixedPointProperty (MotionSpace free many k) := by
  subst h
  intro h
  obtain ⟨x, hx⟩ := h.out (moved (t := chosenTopology true many _) (chosen true many).protected' rfl
    (invariant true many k) Marked.flip)
  exact Marked.free x hx

/-- Compact sets and homeomorphisms: a set that meets all thin sets in finite sets is compact, and
compact sets have this property. Homeomorphisms preserve the system, and group elements act by
homeomorphisms. -/
theorem topology_properties :
    (∀ K : Set (MotionSpace free many k), IsCompact K ↔
      ∀ A, Thin (reserve free many) (reserveFilter free many k) A → (K ∩ A).Finite) ∧
    (∀ f : MotionSpace free many k ≃ₜ MotionSpace free many k, ∀ D ∈ system free many,
      f '' D ∈ system free many) ∧
    ∀ g : (motions free many).G, ∃ f : MotionSpace free many k ≃ₜ MotionSpace free many k,
      ∀ x : Carrier free many, f x = g • x :=
  ⟨fun _ ↦ ⟨fun hK _ hA ↦ thin_compact (t := chosenTopology free many k)
      (𝒟 := system free many) rfl hA hK,
    compact_of_thin (t := chosenTopology free many k) (chosen free many).protected' rfl⟩,
    preserves, fun g ↦ ⟨moved (t := chosenTopology free many k) (chosen free many).protected' rfl
      (invariant free many k) g, fun _ ↦ rfl⟩⟩

instance preirreducibleSpace : PreirreducibleSpace (MotionSpace free many k) :=
  ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ by
    rw [univ_inter]
    exact nonempty_inter (t := chosenTopology free many k) (chosen free many).protected' rfl hU hV
      ⟨x, hx⟩ ⟨y, hy⟩⟩

/-- If only the empty subset of the reserved set is added, then the space is compact. -/
theorem compactSpace (h : k = .trivial) : CompactSpace (MotionSpace free many k) := by
  subst h
  exact ⟨compact_of_top (t := chosenTopology free many _) (chosen free many).protected' rfl rfl _⟩

private theorem filter_spec :
    (reserveFilter free many .ultrafilter).NeBot ∧
      reserve free many ∈ reserveFilter free many .ultrafilter ∧
      reserveFilter free many .ultrafilter ≤ cofinite ∧
      Invariant (motions free many).frame (reserveFilter free many .ultrafilter) ∧
      Tall (reserveFilter free many .ultrafilter) :=
  (filter_exists (chosen free many).protected').choose_spec

theorem not_compactSpace (h : k ≠ .trivial) : ¬CompactSpace (MotionSpace free many k) := by
  intro hc
  have hu : IsCompact (univ : Set (MotionSpace free many k)) := isCompact_univ
  have key : (univ ∩ reserve free many).Finite := by
    cases k
    · exact absurd rfl h
    · exact compact_finite (t := chosenTopology free many .ultrafilter) (𝒟 := system free many) rfl
        (filter_spec (free := free) (many := many)).2.2.2.2 hu
    · have he : Thin (reserve free many) ⊥ (reserve free many) := ⟨subset_rfl, mem_bot⟩
      exact thin_compact (t := chosenTopology free many .all) (𝒟 := system free many) rfl he hu
  exact (chosen free many).protected'.inf (by rwa [univ_inter] at key)

theorem prespectralSpace (h : k ≠ .ultrafilter) : PrespectralSpace (MotionSpace free many k) := by
  cases k
  · exact prespectral_of_top (t := chosenTopology free many _) (chosen free many).protected' rfl rfl
  · exact absurd rfl h
  · exact prespectral (t := chosenTopology free many _) (chosen free many).protected' rfl rfl

theorem compactOpenHomeoGroup (h : k ≠ .ultrafilter) :
    CompactOpenHomeoGroup (MotionSpace free many k) :=
  have := prespectralSpace (free := free) (many := many) h
  compactOpen_of_prespectral_torsion

theorem not_compactOpenHomeoGroup (h : k = .ultrafilter) :
    ¬CompactOpenHomeoGroup (MotionSpace free many k) := by
  subst h
  obtain ⟨hb, he, hu, hi, hF⟩ := filter_spec (free := free) (many := many)
  exact not_group (t := chosenTopology free many .ultrafilter) (chosen free many).protected' rfl hi
    he hu hF

end MotionSpace

end

end TopologyByExample.AlmostDisjointMotion
