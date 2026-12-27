/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Subsets
public import TopologyByExample.Forcing.Cichon.Localization.ReadReal

/-!
# Internal graphs of visible families

A set of possible entries is read once, for all visible indices at the
same time. Trimming it to the index set in the extension gives an internal
function on the whole product of the collapsed index set with ω.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Reflection

open Preparation Filter Point

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Every visible parameter gives a single internal graph reading its
entire family of names. -/
theorem eventually_forward {A : Type v} (F : A → ZFSet.{u} → RealName B) (e : A ↪ ZFSet.{u}) :
    ∀ᶠ t in frames B, ∀ a, e a ∈ t.s.carrier → ∀ I ∈ t.s.carrier,
      ∃ T, Family t.N (t.s.π I) T ∧
        ∀ i ∈ I, i ∈ t.s.carrier → Reads T (t.s.π i) (real t.w (F a i)) := by
  let d := paired e (Function.Embedding.refl _)
  have hw := eventually_point d
    (fun a (w : Point B) => ∀ n k, w ((F a.1 a.2 n).val k) ↔ real w (F a.1 a.2) n = k)
    fun a => eventually_countable_forall.mpr fun n => eventually_read (F a.1 a.2 n)
  filter_upwards [eventually_set (fun a => graphValue (F a)) e, hw,
    eventually_frame (eventually_at (Function.Embedding.refl _) table)] with t hs hr ht a ha I hI
  obtain ⟨T, hT, h⟩ := hs a ha (table I) (ht I hI)
  have hread (i) (hi : i ∈ I) (hi' : i ∈ t.s.carrier) :
      Reads T (t.s.π i) (real t.w (F a i)) := by
    intro n k
    rw [← t.s.entry_eq hi', h _ (entry_mem hi) (t.s.entry_mem hi' n k), graphValue_entry]
    exact hr (a, i) (t.s.pair_mem ha hi') n k
  have htotal : ∀ j ∈ t.s.π I, ∃ x, Reads T j x := by
    intro j hj
    obtain ⟨i, hi', hi, rfl⟩ := t.s.mem.mp hj
    exact ⟨_, hread i hi hi'⟩
  obtain ⟨U, hU, he⟩ := trim_family (t.collapse_mem hI) hT htotal
  exact ⟨U, hU, fun i hi hi' => he _ ((t.s.mem_iff hi').mpr hi) _ (hread i hi hi')⟩

theorem eventually_name_inside :
    ∀ᶠ t in frames B, ∀ x, t.visible x → Inside t.N (real t.w x) := by
  filter_upwards [eventually_forward (fun x _ => x) (nameCode B)] with t h x hx
  obtain ⟨T, hT, hr⟩ := h x hx _ (t.s.nat_mem 1)
  have he := hr (zfNat 0) (zfNat_mem_iff.mpr (by decide)) (t.s.nat_mem 0)
  rw [t.s.nat] at hT he
  exact ⟨T, hT, he⟩

end TopologyByExample.Forcing.Reflection
