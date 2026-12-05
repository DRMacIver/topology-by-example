import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_1
import Engelking.Ch8.S8_1.I8_1_4
open Set Topology
namespace Engelking

universe u

/-- Helper: a member of an entourage of the diagonal is symmetric. -/
private theorem snd_fst_mem_of_isDiagEntourage {X : Type u} {V : Set (X × X)}
    (hV : IsDiagEntourage V) {a b : X} (hab : (a, b) ∈ V) : (b, a) ∈ V :=
  (Set.ext_iff.1 hV.2 (b, a)).1 hab

/-- Engelking 8.1.D.regular. If the topology of a set `X` is induced by a uniformity `𝒰` on `X`,
then `X` is a regular space. -/
theorem isRegularSpace_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) :
    IsRegularSpace X := by
  obtain ⟨hUnif, hInd⟩ := hU
  -- `X` is `T₁`: every singleton is closed, since `X \ {x}` is open by (U4)
  have hT1 : T1Space X := by
    refine ⟨fun x => ?_⟩
    rw [← isOpen_compl_iff]
    refine (hInd _).2 ?_
    intro y hy
    have hyx : y ≠ x := fun h => hy (mem_singleton_iff.2 h)
    have hnot : (y, x) ∉ ⋂₀ U := by
      rw [hUnif.sInter_eq]
      exact fun h => hyx h
    rw [mem_sInter] at hnot
    push Not at hnot
    obtain ⟨V, hV, hn⟩ := hnot
    refine ⟨V, hV, fun z hz hzx => hn ?_⟩
    rw [mem_singleton_iff.1 hzx] at hz
    exact hz
  refine ⟨hT1, ?_⟩
  intro x F hF hx
  -- a ball `B(x, V)` missing `F`, from openness of `X \ F`
  obtain ⟨V, hV, hballV⟩ := (hInd Fᶜ).1 hF.isOpen_compl x hx
  -- `W ∈ 𝒰` with `2W ⊆ V`
  obtain ⟨W, hW, hWV⟩ := hUnif.comp V hV
  -- the set `O` of points whose `𝒰`-ball lies in `B(x, W)`: it is open and contains `x`
  let O : Set X := {y | ∃ W' ∈ U, ballOf y W' ⊆ ballOf x W}
  have hOopen : IsOpen O := by
    refine (hInd O).2 ?_
    intro y hy
    obtain ⟨W₀, hW₀, hsub⟩ := hy
    obtain ⟨W', hW', hcomp⟩ := hUnif.comp W₀ hW₀
    refine ⟨W', hW', fun z hz => ⟨W', hW', fun w hw => ?_⟩⟩
    apply hsub
    exact hcomp ⟨z, hz, hw⟩
  have hxO : x ∈ O := ⟨W, hW, subset_rfl⟩
  have hOsub : ∀ y ∈ O, y ∈ ballOf x W := by
    intro y hy
    obtain ⟨W₀, hW₀, hsub⟩ := hy
    apply hsub
    exact (hUnif.diag W₀ hW₀).1 rfl
  -- the closure of `B(x, W)` lies in `B(x, V)`, hence misses `F`
  have hcl : closure (ballOf x W) ⊆ ballOf x V := by
    intro y hy
    obtain ⟨z, hzW, hzy⟩ :=
      (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U ⟨hUnif, hInd⟩ y
        (ballOf x W)).1 hy W hW
    exact hWV ⟨z, hzW, snd_fst_mem_of_isDiagEntourage (hUnif.diag W hW) hzy⟩
  refine ⟨O, (closure (ballOf x W))ᶜ, hOopen, isClosed_closure.isOpen_compl, hxO,
    fun y hy hyc => hballV (hcl hyc) hy, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun y hy => hy.2 (subset_closure (hOsub y hy.1))

end Engelking
