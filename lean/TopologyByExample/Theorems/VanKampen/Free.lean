/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Binary
import Mathlib.Tactic.TypeStar

/-!
# Free products from simply connected intersections

When the pairwise intersections are simply connected and simultaneous
routes exist, the fundamental group of an open cover is the free product
of the groups of its members. Factor identifications may be specified
independently. In the binary case the route condition follows from path
connectedness of the pieces and the overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Monoid

namespace TopologyByExample.VanKampen

variable {X ι : Type*} [TopologicalSpace X] {U : ι → Set X} {r : X}
    {G : ι → Type*} [∀ i, Group (G i)]

private theorem localLoop_eq_one {W S : Set X} (p : Path r r) (h : range p ⊆ W)
    (hs : W ⊆ S) (hw : IsSimplyConnected W) : localLoop p (h.trans hs) = 1 := by
  have := hw.simplyConnectedSpace
  let f : C(W, S) := ⟨Set.inclusion hs, continuous_inclusion hs⟩
  have e : localLoop p h = 1 := Subsingleton.elim _ _
  exact (congrArg (FundamentalGroup.map f ⟨r, h p.source_mem_range⟩) e).trans (map_one _)

private theorem commonExtension {H : Type*} [Group H] (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) (hr : ∀ i, r ∈ U i)
    (route : ∀ x : X, ∃ p : Path r x, ∀ i, x ∈ U i → range p ⊆ U i)
    (hi : ∀ i j, i ≠ j → IsSimplyConnected (U i ∩ U j))
    (f : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ →* H) :
    ∃! g : FundamentalGroup X r →* H, ∀ i, g.comp (inclusion (hr i)) = f i := by
  refine glueAlongRoutes ho hc hr route f ?_
  intro i j p h k
  by_cases hij : i = j
  · subst j
    rfl
  have hw := hi i j hij
  rw [localLoop_eq_one p (subset_inter h k) inter_subset_left hw,
    localLoop_eq_one p (subset_inter h k) inter_subset_right hw, map_one, map_one]

/-- The fundamental group of an open cover with simultaneous routes and
simply connected pairwise intersections is the free product of its local groups. -/
theorem freeProduct (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hr : ∀ i, r ∈ U i) (route : ∀ x : X, ∃ p : Path r x, ∀ i, x ∈ U i → range p ⊆ U i)
    (hi : ∀ i j, i ≠ j → IsSimplyConnected (U i ∩ U j))
    (e : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i) :
    ∃ A : FundamentalGroup X r ≃* CoprodI G,
      ∀ i, A.toMonoidHom.comp (inclusion (hr i)) =
        (CoprodI.of (M := G) (i := i)).comp (e i).toMonoidHom := by
  let f (i : ι) := (CoprodI.of (M := G) (i := i)).comp (e i).toMonoidHom
  obtain ⟨F, hF, -⟩ := commonExtension ho hc hr route hi f
  let g (i : ι) := (inclusion (hr i)).comp (e i).symm.toMonoidHom
  let B := CoprodI.lift g
  have right : F.comp B = MonoidHom.id _ := by
    refine CoprodI.ext_hom _ _ fun i ↦ MonoidHom.ext fun x ↦ ?_
    have he := DFunLike.congr_fun (hF i) ((e i).symm x)
    simpa [B, g, f] using he
  have left : B.comp F = MonoidHom.id _ := by
    refine (commonExtension ho hc hr route hi (fun i ↦ inclusion (hr i))).unique ?_
      (fun _ ↦ rfl)
    intro i
    rw [MonoidHom.comp_assoc, hF]
    exact MonoidHom.ext fun x ↦ by simp [B, g, f]
  exact ⟨MonoidHom.toMulEquiv F B left right, hF⟩

/-- The binary free product formula for a simply connected overlap. -/
theorem binaryFreeProduct {U : Bool → Set X} {G : Bool → Type*} [∀ i, Group (G i)]
    (ho : ∀ i, IsOpen (U i)) (hc : U false ∪ U true = univ) (hr : ∀ i, r ∈ U i)
    (hp : ∀ i, IsPathConnected (U i)) (hi : IsSimplyConnected (U false ∩ U true))
    (e : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i) :
    ∃ A : FundamentalGroup X r ≃* CoprodI G,
      ∀ i, A.toMonoidHom.comp (inclusion (hr i)) =
        (CoprodI.of (M := G) (i := i)).comp (e i).toMonoidHom := by
  have hc' (x : X) : ∃ i, x ∈ U i := by
    have hx : x ∈ U false ∪ U true := hc.symm ▸ mem_univ x
    exact hx.elim (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
  refine freeProduct ho hc' hr (binary_routes hc hr hp hi.isPathConnected) ?_ e
  rintro (_ | _) (_ | _) h
  · exact (h rfl).elim
  · exact hi
  · rwa [inter_comm]
  · exact (h rfl).elim

end TopologyByExample.VanKampen
