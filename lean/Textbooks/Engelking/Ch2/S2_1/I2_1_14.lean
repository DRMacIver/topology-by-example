import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_8
open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 2.1.14. In a normal space, every countable discrete family of closed sets can be
enlarged to a family of open sets whose closures are pairwise disjoint. The family is indexed by
the positive integers, matching the indexing `i = 1, 2, …` in the book. -/
theorem exists_open_expansion_closure_disjoint_of_discreteFamily
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (F : ℕ+ → Set X) (hF : ∀ i, IsClosed (F i)) (hdisc : DiscreteFamily F) :
    ∃ U : ℕ+ → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      ∀ i j, i ≠ j → closure (U i) ∩ closure (U j) = ∅ := by
  classical
  have hdisc' : ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ F s).Nonempty}.Subsingleton := hdisc
  -- The union `M` of the family. It is closed, since a discrete family is locally finite.
  set M : Set X := ⋃ i, F i with hM_def
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hdisc.locallyFinite
  have hMc : IsClosed M := hlf.isClosed_iUnion hF
  -- Two indices whose sets both meet a common neighbourhood coincide.
  have hsame : ∀ (x : X) (i j : ℕ+), x ∈ F i → x ∈ F j → i = j := by
    intro x i j hi hj
    obtain ⟨U, hU, hs⟩ := hdisc' x
    exact hs (show (U ∩ F i).Nonempty from ⟨x, hU.2, hi⟩)
      (show (U ∩ F j).Nonempty from ⟨x, hU.2, hj⟩)
  -- The index of the (unique) member of the family containing a point of `M`.
  have hcov : ∀ x ∈ M, ∃ i : ℕ+, x ∈ F i := fun x hx => mem_iUnion.1 hx
  choose! idx hidx using hcov
  have hidx_eq : ∀ (x : X) (i : ℕ+), x ∈ F i → idx x = i := by
    intro x i hi
    exact hsame x (idx x) i (hidx x (mem_iUnion.2 ⟨i, hi⟩)) hi
  -- The book's map `f_i ≡ i` on `F_i`, combined into one map `f : M → ℝ`; it is locally constant.
  have hfc : Continuous (fun m : M => ((idx (m : X) : ℕ) : ℝ)) := by
    rw [continuous_iff_continuousAt]
    intro m
    obtain ⟨U, hU, hs⟩ := hdisc' (m : X)
    have hev : ∀ᶠ y : M in 𝓝 m, ((idx (y : X) : ℕ) : ℝ) = ((idx (m : X) : ℕ) : ℝ) := by
      filter_upwards [continuous_subtype_val.continuousAt.preimage_mem_nhds hU.mem_nhds]
        with y hy
      have h1 : idx (y : X) = idx (m : X) :=
        hs (show (U ∩ F (idx (y : X))).Nonempty from ⟨y, hy, hidx (y : X) y.2⟩)
          (show (U ∩ F (idx (m : X))).Nonempty from ⟨m, hU.2, hidx (m : X) m.2⟩)
      rw [h1]
    exact continuousAt_const.congr (hev.mono fun y hy => hy.symm)
  -- Tietze: extend `f` to a continuous `G : X → ℝ`.
  have hext := isContinuouslyExtendable_real_of_isClosed hX hMc
    (fun m : M => ((idx (m : X) : ℕ) : ℝ)) hfc
  unfold IsContinuouslyExtendable at hext
  obtain ⟨G, hGc, hGM⟩ := hext
  have hGm : ∀ m : M, G (m : X) = ((idx (m : X) : ℕ) : ℝ) := fun m => congrFun hGM m
  -- The sets `U_i = G⁻¹(i - 1/3, i + 1/3)`.
  have hcl : ∀ k : ℕ+, closure (G ⁻¹' Ioo (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3))
      ⊆ G ⁻¹' Icc (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3) := by
    intro k
    refine (hGc.closure_preimage_subset _).trans (Set.preimage_mono ?_)
    exact (closure_Ioo (ne_of_lt (by linarith))).subset
  refine ⟨fun k => G ⁻¹' Ioo (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3), ?_, ?_, ?_⟩
  · intro i
    exact hGc.isOpen_preimage _ isOpen_Ioo
  · intro i x hx
    have hxM : x ∈ M := mem_iUnion.2 ⟨i, hx⟩
    have hG : G x = ((i : ℕ) : ℝ) := by
      rw [← hidx_eq x i hx]
      exact hGm ⟨x, hxM⟩
    show G x ∈ Ioo (((i : ℕ) : ℝ) - 1 / 3) (((i : ℕ) : ℝ) + 1 / 3)
    rw [hG]
    exact ⟨by linarith, by linarith⟩
  · intro i j hij
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have h1 : G x ∈ Icc (((i : ℕ) : ℝ) - 1 / 3) (((i : ℕ) : ℝ) + 1 / 3) := hcl i hx.1
    have h2 : G x ∈ Icc (((j : ℕ) : ℝ) - 1 / 3) (((j : ℕ) : ℝ) + 1 / 3) := hcl j hx.2
    obtain ⟨h1a, h1b⟩ := h1
    obtain ⟨h2a, h2b⟩ := h2
    have hne : (i : ℕ) ≠ (j : ℕ) := fun h => hij (PNat.eq h)
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · have h' : (i : ℕ) + 1 ≤ (j : ℕ) := h
      have h'' : ((i : ℕ) : ℝ) + 1 ≤ ((j : ℕ) : ℝ) := by exact_mod_cast h'
      linarith
    · have h' : (j : ℕ) + 1 ≤ (i : ℕ) := h
      have h'' : ((j : ℕ) : ℝ) + 1 ≤ ((i : ℕ) : ℝ) := by exact_mod_cast h'
      linarith

end Engelking
