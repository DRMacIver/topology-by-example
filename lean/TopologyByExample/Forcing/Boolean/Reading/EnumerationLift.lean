/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Boolean.Reading.TableLift
public import TopologyByExample.Forcing.Boolean.Reading.Enumeration

/-!
# A fixed enumeration survives enlargement of the ground

An array of sets indexed in the ground may be named before passing to
a larger model. Provided there are no new countable relations and the
order remains ccc, one may retain the entire table of names for the
members of all its rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.NameTable

open TransitiveModel

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {I D T : ZFSet.{u}} {W : P.Name}
  {h : M.carrier ⊆ N.carrier}

/-- No extra absoluteness check is needed when both tests use the very same name. -/
theorem lift_rows (c : P.NameTable D I T W.row) (hc : HasCCC N.carrier (P.lift h))
    (hold : ∀ A ∈ N.carrier, A ⊆ ZFSet.prod P.P ZFSet.omega →
      IsCountableIn N.carrier A → A ∈ M.carrier)
    (hs : W.SmallRows D) : (P.lift h).NameTable D I T (W.lift h).row := by
  have hm (d) (hd : d ∈ D) (G) (hg : IsGeneric P G) :
      apply (W.eval hg) d ∈ (M.extend _ hg).carrier :=
    apply_mem (W.mem_extend hg) (subset_genericExtension _ hg.one_mem (trans c.domain hd))
  apply c.lift hc hold
  · intro d hd G hg A ha he
    have e : A = apply (W.eval hg) d := by
      ext x
      exact ⟨fun hx ↦ (he x (trans ha hx)).mp hx,
        fun hx ↦ (he x (trans (hm d hd G hg) hx)).mpr hx⟩
    exact e.symm ▸ (hs d hd G hg).2
  exact fun d hd G hg _ _ ↦
    ⟨fun hx ↦ ⟨trans (hm d hd G hg.of_lift) hx, hx⟩, And.right⟩

end TopologyByExample.Forcing.ForcingPoset.NameTable
