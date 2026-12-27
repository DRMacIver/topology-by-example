/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.CohenSymmetry.Batch
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.CohenSymmetry.Traces

/-!
# Independent rows of a Cohen matrix

A proper filter base containing the cofinal traces yields a witness for
every finite mixed choice of columns on the twin rows. Each selected
entry can be witnessed by a condition compatible with the given generic
condition. Agreement on the root makes the witnesses pairwise compatible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J C F R S p L : ZFSet.{u}}
  {G : Set ZFSet.{u}} {T : Set (ZFSet.{u} × ZFSet.{u})}

/-- Each set containing entries from arbitrarily late rows belongs to L.
The reals quantified here are those of the indicated model N. -/
def Captures (N : Set ZFSet.{u}) (κ C L : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ E ∈ N, E ⊆ ZFSet.omega → (∀ γ ∈ κ, ∃ i ∈ κ, γ ∈ i ∧
    ∃ c ∈ C, ∀ n ∈ ZFSet.omega, A i c n → n ∈ E) → E ∈ L

namespace Twins

variable (h : Twins M (ZFSet.prod C ZFSet.omega) F J R S)
include h

private theorem combine (hG : IsGeneric (Add M) G)
    (ht : Test J C T) (hp : p ∈ G) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (hall : ∀ x ∈ T, n ∈ traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R
      (genericSet (Add M) G) x.1 x.2 p) :
    ∃ r ∈ (Add M).P, (Add M).Le r p ∧ Decides (Add M).P F T r := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hpp := hG.subset hp
  have hchoose (x : ZFSet.{u} × ZFSet.{u}) (hx : x ∈ T) :
      ∃ a ∈ (Add M).P, Hit F x.1 (ZFSet.pair x.2 n) a ∧ (Add M).Compat p a ∧
        Correct R (genericSet (Add M) G) a := by
    obtain ⟨_, d, _, rfl, a, ha, hh, ⟨r, hr, hpr, har⟩, hcor⟩ := ZFSet.mem_sep.mp (hall x hx)
    exact ⟨a, ha, hh, ⟨r, hr, (cohenPoset_le_iff hk).mpr ⟨hr, hpp, hpr⟩,
      (cohenPoset_le_iff hk).mpr ⟨hr, ha, har⟩⟩, hcor⟩
  choose! a ha hh hpa hcor using hchoose
  have hcomp (x : ZFSet.{u} × ZFSet.{u}) (hx : x ∈ T)
      (y : ZFSet.{u} × ZFSet.{u}) (hy : y ∈ T) : (Add M).Compat (a x) (a y) := by
    by_cases he : x.1 = y.1
    · have e := ht.unique hx hy he
      subst y
      exact .refl (ha x hx)
    exact h.correct_compat hG (ht.valid _ hx).1 (ht.valid _ hy).1 he
      (ZFSet.pair_mem_prod.mpr ⟨(ht.valid _ hx).2, hn⟩)
      (ZFSet.pair_mem_prod.mpr ⟨(ht.valid _ hy).2, hn⟩)
      (hh _ hx) (hh _ hy) (hcor _ hx) (hcor _ hy)
  have hfin := (ht.finite.image a).insert p
  obtain ⟨r, hr, hsub, _⟩ := common_extension hk hfin (by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact hpp
    exact ha _ hx) (by
    rintro _ (rfl | ⟨x, hx, rfl⟩) _ (rfl | ⟨y, hy, rfl⟩)
    · exact .refl hpp
    · exact hpa _ hy
    · exact (hpa _ hx).symm
    exact hcomp _ hx _ hy)
  refine ⟨r, hr, (cohenPoset_le_iff hk).mpr ⟨hr, hpp, hsub _ (Set.mem_insert _ _)⟩,
    n, hn, fun x hx ↦ ⟨a x, ha _ hx, hh _ hx, hsub _ ?_⟩⟩
  exact Set.mem_insert_of_mem _ (Set.mem_image_of_mem _ hx)

/-- Every finite test on the twin rows succeeds in the extension. -/
theorem independent (hG : IsGeneric (Add M) G) (hc : C ∈ M)
    (hl : Proper L)
    (hcap : Captures (genericExtension M (Add M).P G) (aleph2In M) C L (Entry F G))
    (ht : Test J C T) : ∃ n ∈ ZFSet.omega, ∀ x ∈ T, Entry F G x.1 x.2 n := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hinc := subset_genericExtension (Add M) hG.one_mem
  have := transitiveModel_genericExtension hG
  have hcone (p : ZFSet.{u}) (hp : p ∈ G) :
      ∃ r ∈ (Add M).P, (Add M).Le r p ∧ Decides (Add M).P F T r := by
    let E (x : ZFSet.{u} × ZFSet.{u}) := traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R
      (genericSet (Add M) G) x.1 x.2 p
    have hE (x : ZFSet.{u} × ZFSet.{u}) (hx : x ∈ T) : E x ∈ L := by
      obtain ⟨hi, hcol⟩ := ht.valid _ hx
      have he := trace_mem (hinc (Add M).P_mem) (hinc h.columns) (hinc h.ground)
        (hinc h.root) (genericSet_mem_genericExtension (Add M) hG.toIsFilter)
        (hinc (trans h.large.mem hi)) (hinc (trans hc hcol))
        (hinc (trans (Add M).P_mem (hG.subset hp)))
      refine hcap (E x) he ZFSet.sep_subset (fun γ hγ ↦ ?_)
      obtain ⟨j, hj, hγj, h'⟩ := h.trace_cofinal hG hi hcol hp hγ
      exact ⟨j, hj, hγj, x.2, hcol, h'⟩
    obtain ⟨n, hn, hn'⟩ := hl.meet ht.finite E hE
    exact h.combine hG ht hp hn hn'
  obtain ⟨r, hr, n, hn, hw⟩ := IsGeneric.meets_of_refinements hG
    (ht.definable h.large.mem hc (Add M).P_mem h.ground) hcone
  refine ⟨n, hn, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hh, hsub⟩ := hw x hx
  exact ⟨a, hG.upward hr ha ((cohenPoset_le_iff hk).mpr ⟨hG.subset hr, ha, hsub⟩), hh⟩

end Twins

end TopologyByExample.Forcing.CohenSymmetry
