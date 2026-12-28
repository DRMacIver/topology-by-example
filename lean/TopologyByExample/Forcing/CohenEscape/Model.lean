/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.CohenEscape.Density
public import TopologyByExample.Forcing.CohenEscape.Gaps
public import TopologyByExample.Forcing.CohenEscape.Support

/-!
# Escape and the covering number in the same Cohen extension

Reserve one coordinate per stage after reading the rules. Each branch bit
depends on countably many coordinates. Closing a stage under the bounds
on their indices leaves its reserved coordinate free for all earlier bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

/-- Adding ℵ₂ Cohen reals gives escape on closure points for every family
of finite positive tests, including families added by the forcing. -/
theorem escape_extension (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) :
    EscapeIn (M.extend (Add M.carrier) hG).carrier := by
  let P := CohenSymmetry.Add M.carrier
  have h1 := ccc_aleph1In_eq M P (cohenPoset_hasCCC aleph2In_mem) hG
  unfold EscapeIn
  rw [h1]
  intro R hR
  obtain ⟨F, hf⟩ := exists_reading M hG records_mem hR
  obtain ⟨j, hj, hi, hfree⟩ := exists_fresh_coordinates records_mem records_small hf.nice
  obtain ⟨π, hπ, hinj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  obtain ⟨g, hg, hgap⟩ := gap_sequence M hj hi hπ hinj hG
  refine ⟨g, hg, ?_⟩
  intro X hX _
  obtain ⟨H, hh⟩ := exists_reading M hG aleph1In_mem hX
  obtain ⟨b, hb, hbf, hbound⟩ := exists_support_bound hj hi hh.nice
  refine ⟨b, subset_genericExtension P hG.one_mem hb, hbf, ?_⟩
  intro a ha hc
  refine escape_at hG hf hh hπ hinj (apply_mem_codomain hi.1 ha) ha (hfree a ha) ?_ (hgap a ha)
  intro i hi p hp m v h
  have hia := isOrdinal_aleph1In.isTransitive _ ha hi
  exact ZFSet.mem_irrefl a
    ((isOrdinal_aleph1In.mem ha).isTransitive _ (hc i hi) (hbound i hia a ha p hp m v h))

/-- A single model satisfies both the escape principle and the strict
lower bound on the covering number of category. -/
theorem exists_model : ∃ M : CTM.{u}, EscapeIn M.carrier ∧ ¬MeagreCoveringEqAleph1In M.carrier := by
  obtain ⟨M, _⟩ := exists_ctm_ch_constructible.{u}
  let P := CohenSymmetry.Add M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, escape_extension M hG, cohenPoset_not_meagreCoveringEqAleph1In M
    aleph2In_mem not_hasInjectionIn_aleph2In_aleph1In hG⟩

end TopologyByExample.Forcing.CohenEscape
