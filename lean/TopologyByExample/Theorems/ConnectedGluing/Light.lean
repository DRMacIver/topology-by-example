/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Genealogy
public import TopologyByExample.Theorems.ConnectedGluing.Atlas

/-!
# A criterion for totally disconnected subspaces of the gluing

Each anchor route gives a family of maps to the seed, continuous on
subspaces retaining at most the anchored old port in each sheet.
These maps separate the points of such a subspace. We apply this both to
individual fibres and to the complement of the reference roots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

/-! ## Routing branches to one seed sheet

For a fixed fibre, each sheet has just one old port of the selected
label. For the complement of the roots, at most one old port remains.
In both situations a branch can be collapsed towards a chosen sheet by
recursively following the one possible attachment to an earlier generation.
-/

section

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] {t : Schedule s Y}

/-- The anchor of a parent specifies which old port can survive. -/
structure Route (t : Schedule s Y) where
  /-- The core point used for the attachment. -/
  anchor : t.Core → t.Core
  /-- Passing to an anchor does not increase the generation. -/
  length : ∀ k, (anchor k).1.length ≤ k.1.length

namespace Route

variable (r : Route t) (i : t.Index)

/-- The selected port of the target sheet in its anchor label. -/
def home : s.D := (t.fan i.2).w (t.label (r.anchor i.1))

/-- Send roots to the anchor port of the target sheet. For a child, stop if
it belongs to that sheet and otherwise recurse on the anchor at birth. -/
def travel (k : t.Core) : s.D :=
  open Classical in
  match k with
  | ([], _) => r.home i
  | (p :: l, z) =>
    if ((l, z), p.val.1) = i then p.val.2 else travel (r.anchor (l, z))
termination_by k.1.length
decreasing_by exact Nat.lt_succ_of_le (r.length (l, z))

lemma travel_root (z : Y) : r.travel i (t.root z) = r.home i := by
  rw [root, travel]

lemma travel_child (u : s.D) (hu : u ∉ range (t.fan i.2).w) :
    r.travel i (t.child i u hu) = u := by
  rw [child, travel, ite_eq_left rfl]

lemma travel_other (j : t.Index) (h : j ≠ i) (u : s.D)
    (hu : u ∉ range (t.fan j.2).w) :
    r.travel i (t.child j u hu) = r.travel i (r.anchor j.1) := by
  rw [child, travel, ite_eq_right h]

lemma travel_short (k : t.Core) (h : k.1.length ≤ i.1.1.length) :
    r.travel i k = r.home i := by
  rcases t.root_or_child k with hk | ⟨j, u, hu, rfl⟩
  · rw [hk, travel_root]
  rw [t.child_length] at h
  have hne : j ≠ i := by
    intro he
    rw [he] at h
    exact Nat.not_succ_le_self _ h
  rw [travel_other r i j hne]
  exact travel_short (r.anchor j.1) ((r.length _).trans (Nat.le_of_succ_le h))
termination_by k.1.length
decreasing_by
  subst k
  exact Nat.lt_succ_of_le (r.length j.1)

lemma travel_fan (j : t.Index) (z : Y) (h : t.ref j.1 z = r.anchor j.1) :
    r.travel i (t.attach j ((t.fan j.2).w z)) = r.travel i (r.anchor j.1) := by
  rw [attach_fan, h]

/-- The target sees the selected fan port and all the fresh ports at their
own coordinates. -/
lemma travel_target (d : s.D)
    (h : ∀ z, d = (t.fan i.2).w z → t.ref i.1 z = r.anchor i.1) :
    r.travel i (t.attach i d) = d := by
  by_cases hd : d ∈ range (t.fan i.2).w
  · obtain ⟨z, rfl⟩ := hd
    rw [travel_fan _ _ _ _ (h z rfl), travel_short _ _ _ (r.length _),
      home, ← h z rfl, label_ref]
  rw [t.attach_fresh i d hd, travel_child]

/-- On all other sheets the surviving ports have a single value. -/
lemma travel_source (j : t.Index) (hj : j ≠ i) (d : s.D)
    (h : ∀ z, d = (t.fan j.2).w z → t.ref j.1 z = r.anchor j.1) :
    r.travel i (t.attach j d) = r.travel i (r.anchor j.1) := by
  by_cases hd : d ∈ range (t.fan j.2).w
  · obtain ⟨z, rfl⟩ := hd
    exact travel_fan r i j z (h z rfl)
  rw [t.attach_fresh j d hd, travel_other r i j hj]

/-- Among all core points born no later than the indicated child, that child
alone maps to its birth port. -/
lemma detects_child (d : s.D) (hd : d ∉ range (t.fan i.2).w) (k : t.Core)
    (hk : k.1.length ≤ (t.child i d hd).1.length) (he : r.travel i k = d) :
    k = t.child i d hd := by
  have hn : r.home i ≠ d := fun h ↦ hd ⟨_, h⟩
  rcases t.root_or_child k with h | ⟨j, u, hu, rfl⟩
  · rw [h, travel_root] at he
    exact (hn he).elim
  by_cases h : j = i
  · subst j
    rw [travel_child] at he
    subst u
    rfl
  rw [t.child_length, t.child_length] at hk
  rw [travel_other r i j h, travel_short _ _ _
    ((r.length _).trans (Nat.le_of_succ_le_succ hk))] at he
  exact (hn he).elim

end Route

end Schedule

end

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] {t : Schedule s Y}

namespace Route

variable (r : Route t) (a : Atlas s t.attach)

/-- No old attachment except the anchor survives on this subspace. -/
def Supports (A : Set a.X) : Prop :=
  ∀ k z, a.core (t.ref k z) ∈ A → t.ref k z = r.anchor k

/-- Map to one target seed. Everything off the target sheet goes to a port. -/
def probe (i : t.Index) : a.X → s.Z :=
  open Classical in
  a.fill (s.port ∘ r.travel i)
    (fun j z ↦ if j = i then z else s.port (r.travel i (r.anchor j.1)))

lemma probe_core (i : t.Index) (k : t.Core) :
    r.probe a i (a.core k) = s.port (r.travel i k) := by
  rw [probe, Atlas.fill_core, comp_apply]

lemma probe_off (i : t.Index) (z : s.Z) (hz : z ∉ range s.port) :
    r.probe a i (a.sheet i z) = z := by
  rw [probe, Atlas.fill_off _ _ _ i z hz, ite_eq_left rfl]

lemma detects_off (i : t.Index) (z : s.Z) (hz : z ∉ range s.port) (x : a.X)
    (h : r.probe a i x = z) : x = a.sheet i z := by
  rcases a.cases x with ⟨k, rfl⟩ | ⟨j, v, hv, rfl⟩
  · rw [probe_core] at h
    exact (hz ⟨_, h⟩).elim
  by_cases he : j = i
  · subst j
    rw [probe_off _ _ i v hv] at h
    rw [h]
  rw [probe, Atlas.fill_off _ _ _ j v hv, ite_eq_right he] at h
  exact (hz ⟨_, h⟩).elim

variable {a} {A : Set a.X}

lemma probe_target (ha : r.Supports a A) (i : t.Index) (z : s.Z)
    (hz : a.sheet i z ∈ A) : r.probe a i (a.sheet i z) = z := by
  by_cases h : z ∈ range s.port
  · obtain ⟨d, rfl⟩ := h
    rw [a.ports, probe_core]
    refine congrArg s.port (r.travel_target i d ?_)
    rintro w rfl
    rw [a.ports, t.attach_fan] at hz
    exact ha i.1 w hz
  exact r.probe_off a i z h

lemma probe_source (ha : r.Supports a A) (i j : t.Index) (hj : j ≠ i)
    (z : s.Z) (hz : a.sheet j z ∈ A) :
    r.probe a i (a.sheet j z) = s.port (r.travel i (r.anchor j.1)) := by
  by_cases h : z ∈ range s.port
  · obtain ⟨d, rfl⟩ := h
    rw [a.ports, probe_core]
    refine congrArg s.port (r.travel_source i j hj d ?_)
    rintro w rfl
    rw [a.ports, t.attach_fan] at hz
    exact ha j.1 w hz
  rw [probe, Atlas.fill_off _ _ _ j z h, ite_eq_right hj]

lemma continuous_probe (ha : r.Supports a A) (i : t.Index) :
    ContinuousOn (r.probe a i) A :=
  a.continuous_branch i id continuous_id (fun j ↦ s.port (r.travel i (r.anchor j.1)))
    (r.probe_target ha i) (r.probe_source ha i)

private lemma core_short (ha : r.Supports a A) (k l : t.Core)
    (hk : a.core k ∈ A) (hl : a.core l ∈ A) (h : ∀ i, r.travel i k = r.travel i l)
    (hle : k.1.length ≤ l.1.length) : k = l := by
  rcases t.root_or_child l with he | ⟨i, u, hu, rfl⟩
  · have he' : k = t.root k.2 := by
      rcases t.root_or_child k with hk | ⟨i, u, hu, rfl⟩
      · exact hk
      rw [he, child_length] at hle
      exact (Nat.not_succ_le_zero _ hle).elim
    have hk' := ha (t.root k.2) k.2 (by rwa [t.ref_root, ← he'])
    have hl' := ha (t.root k.2) l.2 (by rwa [t.ref_root, ← he])
    rw [t.ref_root, ← he'] at hk'
    rw [t.ref_root, ← he, ← he'] at hl'
    exact hk'.trans hl'.symm
  exact r.detects_child i u hu k hle ((h i).trans (r.travel_child i u hu))

/-- The maps to the various seed sheets separate all pairs in the subspace. -/
lemma separates (ha : r.Supports a A) {x y : a.X} (hx : x ∈ A) (hy : y ∈ A)
    (h : ∀ i, r.probe a i x = r.probe a i y) : x = y := by
  rcases a.cases x with ⟨k, rfl⟩ | ⟨i, z, hz, rfl⟩
  · rcases a.cases y with ⟨l, rfl⟩ | ⟨i, z, hz, rfl⟩
    · have he (i) : r.travel i k = r.travel i l := by
        apply s.injective
        rw [← r.probe_core a, ← r.probe_core a]
        exact h i
      apply congrArg a.core
      rcases le_total k.1.length l.1.length with hle | hle
      · exact r.core_short ha k l hx hy he hle
      exact (r.core_short ha l k hy hx (fun i ↦ (he i).symm) hle).symm
    exact r.detects_off a i z hz _ ((h i).trans (r.probe_off a i z hz))
  exact (r.detects_off a i z hz _ ((h i).symm.trans (r.probe_off a i z hz))).symm

/-- The general branch criterion for total disconnectedness. -/
theorem totally_disconnected (ha : r.Supports a A) : IsTotallyDisconnected A := by
  intro E he hp x hx y hy
  apply r.separates ha (he hx) (he hy)
  intro i
  exact (hp.image _ ((r.continuous_probe ha i).mono he)).subsingleton
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end Route

variable (t) (a : Atlas s t.attach)

/-- The reference points. -/
def roots : Set a.X := range (a.core ∘ t.root)

lemma roots_subset : t.roots a ⊆ range a.core := range_comp_subset_range _ _

/-- Deleting all reference points leaves a totally disconnected space. -/
theorem dispersion : IsTotallyDisconnected (t.roots a)ᶜ := by
  let r : Route t := ⟨id, fun _ ↦ le_rfl⟩
  apply r.totally_disconnected
  intro k z h
  by_cases he : z = t.label k
  · rw [he, ref_label]
    rfl
  rw [ref, ite_eq_right he] at h
  exact (h ⟨z, rfl⟩).elim

/-- The anchor route for one fixed label. -/
def fibreRoute (y : Y) : Route t :=
  ⟨fun k ↦ t.ref k y, fun k ↦ t.ref_length k y⟩

lemma fibre_supports {L : a.X → Y} (hc : ∀ k, L (a.core k) = t.label k) (y : Y) :
    (t.fibreRoute y).Supports a (L ⁻¹' {y}) := by
  intro k z hz
  change L _ = y at hz
  rw [hc, label_ref] at hz
  rw [hz]
  rfl

/-- Every fibre of a map extending the prescribed labels is totally disconnected. -/
theorem light {L : a.X → Y} (hc : ∀ k, L (a.core k) = t.label k) (y : Y) :
    IsTotallyDisconnected (L ⁻¹' {y}) :=
  (t.fibreRoute y).totally_disconnected (t.fibre_supports a hc y)


private lemma fibre_travel (i : t.Index) (y : Y) (k : t.Core) (hk : t.label k = y) :
    t.pieceLabel i (s.port ((t.fibreRoute y).travel i k)) = y := by
  rw [pieceLabel, comp_apply, s.project_port]
  induction k using (measure fun l : t.Core ↦ l.1.length).wf.induction with
  | h k ih =>
    rcases t.root_or_child k with he | ⟨j, u, hu, rfl⟩
    · rw [he, Route.travel_root, Route.home, Fan.left]
      exact t.label_ref _ _
    by_cases he : j = i
    · subst j
      rw [Route.travel_child]
      exact hk
    rw [Route.travel_other _ _ _ he]
    exact ih _ (Nat.lt_succ_of_le (t.ref_length j.1 y)) (t.label_ref j.1 y)

/-- On an actual label fibre the probe gives a continuous retraction onto
the part of that fibre on any one sheet. -/
theorem fibre_retraction {L : a.X → Y} (hc : ∀ k, L (a.core k) = t.label k)
    (hs : ∀ i z, L (a.sheet i z) = t.pieceLabel i z) (y : Y) (i : t.Index) :
    ∃ R : a.X → a.X, ContinuousOn R (L ⁻¹' {y}) ∧
      MapsTo R (L ⁻¹' {y}) (range (a.sheet i) ∩ L ⁻¹' {y}) ∧
      EqOn R id (range (a.sheet i) ∩ L ⁻¹' {y}) := by
  let r := t.fibreRoute y
  have hr := t.fibre_supports a hc y
  have he : EqOn (a.sheet i ∘ r.probe a i) id (range (a.sheet i) ∩ L ⁻¹' {y}) := by
    rintro _ ⟨⟨z, rfl⟩, hz⟩
    exact congrArg (a.sheet i) (r.probe_target hr i z hz)
  refine ⟨_, (a.embedding i).continuous.comp_continuousOn (r.continuous_probe hr i), ?_, he⟩
  intro x hx
  refine ⟨mem_range_self _, ?_⟩
  rcases a.cases x with ⟨k, rfl⟩ | ⟨j, z, -, rfl⟩
  · change L (a.sheet i (r.probe a i (a.core k))) = y
    rw [hs, Route.probe_core]
    exact t.fibre_travel i y k ((hc k).symm.trans hx)
  by_cases hj : j = i
  · subst j
    rwa [he ⟨mem_range_self z, hx⟩]
  change L (a.sheet i (r.probe a i (a.sheet j z))) = y
  rw [hs, r.probe_source hr i j hj z hx]
  exact t.fibre_travel i y _ (t.label_ref j.1 y)

end Schedule

end TopologyByExample.ConnectedGluing
