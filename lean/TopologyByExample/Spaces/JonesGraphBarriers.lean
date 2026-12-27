/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphFiniteness
public import TopologyByExample.Spaces.JonesGraphProfiles

/-!
# Dealing with cycles that visit a marked input

An unmarked edge on such a cycle can be moved to eliminate
the cycle. For a fully marked cycle we can change the multiplier
of its first horizontal edge without changing any of its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

theorem avoid_value {P : ℝ → Prop} (h : ∀ᶠ x in 𝓝 (0 : ℝ), P x) (t : ℝ) :
    ∃ x, P x ∧ x ≠ t := by
  have hi := infinite_of_mem_nhds (0 : ℝ) (show {x | P x} ∈ 𝓝 0 from h)
  obtain ⟨x, hx, hn⟩ := not_subset.mp (show ¬{x | P x} ⊆ {t} from
    fun hs ↦ hi ((finite_singleton t).subset hs))
  exact ⟨x, hx, hn⟩

namespace Pattern

variable {G : Set Skew} {n : ℕ} {p : Pattern G n} {k : Bands n}
    {d : Draft} {P : Set ℝ} {u : Coords n} {U : Set Draft}

theorem break_cycle (hu : u ∈ p.solutions k d)
    (hp : P.Finite) {j l : Edge n} (hj : u j ∈ P) (hl : u l ∉ P) (hn : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ ∀ v ∈ p.solutions k e, v j ≠ u j := by
  let Q := P ∪ u '' {l}ᶜ
  have hq : Q.Finite := hp.union ((toFinite _).image u)
  have ha : u l ∉ Q := by
    rintro (h | ⟨i, hi, he⟩)
    · exact hl h
    exact hi (Bands.injective hu.1 he)
  obtain ⟨b, hb, he⟩ := Pulse.away hq ha
  obtain ⟨t, ⟨e, hn', ht⟩, ht'⟩ := avoid_value (Draft.horizontal hn b) 0
  have hf := ht.frozen (P := Q) (fun x hx ↦ Pulse.zero (hb x hx))
  refine ⟨e, hn', hf.mono subset_union_left, fun v hv hm ↦ ?_⟩
  have hjl : j ≠ l := by rintro rfl; exact hl hj
  have hx : e.axis (u l) = d.axis (u l) :=
    Solves.agree hu.2 hv.2 l (fun i hi ↦ (hf _ (Or.inr ⟨i, hi, rfl⟩)).1.symm) hjl hm.symm
  rw [ht.axis, he.self_of_nhds, mul_one] at hx
  exact ht' (add_eq_left.mp hx)

theorem simple_cycle (hu : u ∈ p.solutions k d)
    (hp : P.Finite) (hm : ∀ i, u i ∈ P) (hn : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ u ∈ p.solutions k e ∧ p.Simple e (u 0) := by
  obtain ⟨b, hb, -, hd, hx⟩ := Pulse.tilted hp (u 0)
  obtain ⟨t, ⟨e, hn', ht⟩, ht'⟩ :=
    avoid_value (Draft.horizontal hn b) ((p.required d).slope (u 0) - d.axis.slope (u 0))
  have hf := ht.frozen hb
  have hs := Solves.freeze hu.2 hf hm
  have ha := hs.local_required (e := d) (fun i hi ↦ ht.agreeAt (hx _ (hm i)
    ((Bands.injective hu.1).ne hi)))
  refine ⟨e, hn', hf, ⟨hu.1, hs⟩, ?_⟩
  intro hh
  rw [ha.2, ht.slope, hd, mul_one] at hh
  exact ht' (eq_sub_of_add_eq' hh)

end Pattern

end TopologyByExample.JonesGraph
