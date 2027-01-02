/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.RealCodes

/-!
# Countable tightness of Cantor space implies countable choice for sets of reals

Only the empty point is used. A countable family accumulating
there supplies arbitrarily long finite selections. Its injection
into ω canonically selects such a code for each requested length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube.Coding

open Arithmetic

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w d o B R C : M.Domain}

/-- Decode a selector from a countable set of arbitrarily long codes. -/
theorem decode (hw : M.Naturals w) (hb : ∀ x ∈ B, x ⊆ w) (hc : M.BoundedBy C w)
    (hv : ∀ y ∈ C, Valid M w d B R y)
    (hl : ∀ i ∈ w, ∃ y ∈ C, ∃ n ∈ w, First M y n ∧ i ∈ n) :
    ∃ f, M.Picks w B R f := by
  obtain ⟨g, hg, he⟩ := (hc.selects hw w).graph
    (P := fun i y => ∃ n ∈ w, First M y n ∧ i ∈ n) hl
  have hd : M.RelDef fun i x => M.Edge R i x ∧
      ∃ y, M.Edge g i y ∧ ∃ n ∈ w, First M y n ∧ Reads M w d y n i x := by set_definable
  obtain ⟨f, hf, het⟩ := hd.maps w B (by
    intro i hi
    obtain ⟨y, hy, hey⟩ := hg.total hi
    obtain ⟨n, hn, hfirst, hlen⟩ := he i hi y hey
    obtain ⟨m, hm, hfirst', ht⟩ := hv y hy
    obtain rfl := hfirst.unique hfirst' hw hn hm
    obtain ⟨x, hx, hr, ht'⟩ := ht i hlen
    exact ⟨x, hx, hr, y, hey, n, hn, hfirst, ht'⟩) (by
    rintro i _ x hx z hz ⟨_, y, hy, n, hn, h₁, e⟩ ⟨_, y', hy', m, hm, h₂, e'⟩
    obtain rfl := hg.unique hy hy'
    obtain rfl := h₁.unique h₂ hw hn hm
    exact e.unique e' (hb x hx) (hb z hz))
  exact ⟨f, hf, fun i _ x hx => ((het i x).mp hx).2.2.1⟩

theorem selectors_of_tight (hw : M.Naturals w) (hd : Doubles M w o d)
    (ht : CountablyTight M w (M.power w) (opens w w)) (hb : ∀ x ∈ B, x ⊆ w)
    (hr : ∀ i ∈ w, ∃ x ∈ B, M.Edge R i x) : ∃ f, M.Picks w B R f := by
  let A := M.cut (M.power w) (Valid M w d B R)
  have ea (y) : y ∈ A ↔ y ∈ M.power w ∧ Valid M w d B R y := mem_cut
  have ho : o ∈ M.power w := mem_power.mpr (hd.1.subset _)
  have had : Adherent M (opens w w) A o := by
    intro U hu hou
    obtain ⟨F, ⟨fs, ff⟩, hF⟩ := (mem_opens.mp hu).2 _ hou
    obtain ⟨n, hn, hn'⟩ := ff.bounded hw fs
    obtain ⟨y, hy, hf, hv⟩ := encode hw hd hr hn
    exact ⟨y, (ea y).mpr ⟨hy, hv⟩, hF y hy fun j hj =>
      iff_of_false (hf.2 _ (hn' _ hj)) (hd.1 _)⟩
  obtain ⟨C, hs, hc, had'⟩ := ht A (fun y hy => ((ea y).mp hy).1) o ho had
  have hv (y) (hy : y ∈ C) := ((ea y).mp (hs _ hy)).2
  refine decode hw hb hc hv ?_
  intro i hi
  obtain ⟨k, hk, hnext⟩ := hw.step _ hi
  have hpart : FinitePart M w w k := ⟨hw.down hk, Finite.of_mem hk⟩
  obtain ⟨y, hy, he⟩ := had' _ (cylinder_open hpart o) (self_mem_cylinder _ ho)
  obtain ⟨n, hn, hf, _⟩ := hv _ hy
  have miss (e : n ∈ k) := hd.1 _ (((mem_cylinder.mp he).2 _ e).mp hf.1)
  refine ⟨y, hy, n, hn, hf, ?_⟩
  rcases hw.compare hi hn with h | h | h
  · exact h
  · exact (miss (h ▸ hnext.mem)).elim
  · exact (miss (hnext.subset _ h)).elim

theorem realChoice_of_tight (hw : M.Naturals w)
    (ht : CountablyTight M w (M.power w) (opens w w)) : M.profile .realChoice := by
  obtain ⟨o, d, hd⟩ := doubling hw
  apply hw.profile_real.mpr
  intro B hb
  exact selectsOn_of_graph (fun _ hr => selectors_of_tight hw hd ht hb hr)

end Topology.Cube.Coding

end TopologyByExample.Forcing.MembershipModel
