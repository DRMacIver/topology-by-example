/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5147: every Noetherian first-countable $d$-space is countable

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF`
by showing `countable_of_noetherian_of_dSpace_of_firstCountable`: every Noetherian first-countable
$d$-space is countable.

Suppose for contradiction that $X$ is an uncountable Noetherian first-countable $d$-space.
1. Since $X$ is Noetherian, the closed subsets of $X$ satisfy the descending chain condition, so
   there is a minimal uncountable closed subset $F \subseteq X$.
2. For any countable subset $C \subseteq F$, each $x \in C$ has a countable open neighbourhood
   basis `(U_{x,n})` ($n \in \mathbb{N}$). Each $F \setminus U_{x,n}$ is a proper closed subset of
   $F$, hence countable by minimality of $F$. Thus
   $C \cup \bigcup_{x \in C, n} (F \setminus U_{x,n})$ is countable, so there exists $y \in F$
   strictly above every $x \in C$ in the specialisation order.
3. By well-founded recursion along `OmegaOne`, we obtain a strictly increasing $\omega_1$-chain
   $f : \omega_1 \to F$ under the specialisation order.
4. Its range $D$ is nonempty and directed, so since $X$ is a $d$-space, $D$ has a specialisation
   least upper bound $s \in \overline{D}$.
5. By first countability at $s$, take a countable open neighbourhood basis `(V_n)`
   ($n \in \mathbb{N}$) of $s$. Each $V_n$ meets $D$ at some $f(\alpha_n)$. Since `OmegaOne`
   has uncountable cofinality, pick $\alpha$ bounding all $\alpha_n$ above, and pick
   $\gamma > \alpha$. Then $f(\alpha) \in V_n$ for every $n$, whence `SpecLE s (f α)`,
   contradicting `SpecLE (f α) (f γ)` with `f α ≠ f γ` and `SpecLE (f γ) s`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5147

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

private theorem closed_wf_of_noetherian (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] :
    WellFounded (fun (A B : TopologicalSpace.Closeds X) ↦ A < B) := by
  have hwf : WellFounded (fun (U V : TopologicalSpace.Opens X) ↦ V < U) :=
    wellFounded_gt
  refine Subrelation.wf (r := InvImage (fun U V : TopologicalSpace.Opens X ↦ V < U)
      (fun F : TopologicalSpace.Closeds X ↦ F.compl)) ?_ (InvImage.wf _ hwf)
  intro A B hAB
  change B.compl < A.compl
  rw [lt_iff_le_and_exists_mem_notMem] at hAB ⊢
  obtain ⟨hle, x, hxB, hxA⟩ := hAB
  exact ⟨compl_subset_compl.mpr hle, x, hxA, not_not.mpr hxB⟩

/-- Every Noetherian first-countable $d$-space is countable. -/
public theorem countable_of_noetherian_of_dSpace_of_firstCountable {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] [DSpace X] [FirstCountableTopology X] :
    Countable X := by
  classical
  have : T0Space X := DSpace.t0
  by_contra hunc
  have hwf := closed_wf_of_noetherian X
  let S : Set (TopologicalSpace.Closeds X) := { F | ¬ (F.carrier : Set X).Countable }
  have hS_ne : S.Nonempty := ⟨⊤, fun hc ↦ hunc (Set.countable_univ_iff.mp hc)⟩
  let F := hwf.min S hS_ne
  have hF_unc : ¬ (F.carrier : Set X).Countable := hwf.min_mem S hS_ne
  have hF_min : ∀ G : TopologicalSpace.Closeds X, G < F → (G.carrier : Set X).Countable := by
    intro G hGF; by_contra hG_unc; exact @WellFounded.not_lt_min _ _ hwf S G hG_unc hGF
  have hstep : ∀ C : Set X, C ⊆ F.carrier → C.Countable →
      ∃ y ∈ F.carrier, ∀ x ∈ C, SpecLE x y ∧ x ≠ y := by
    intro C hCF hCcnt
    have hbasis : ∀ x : C, ∃ U : ℕ → Set X,
        (∀ n, x.val ∈ U n ∧ IsOpen (U n)) ∧ (𝓝 x.val).HasAntitoneBasis U :=
      fun x ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
    choose U hU_mem hU_basis using hbasis
    have hdiff_cnt : ∀ (x : C) (n : ℕ), ((F.carrier : Set X) \ U x n).Countable := by
      intro x n
      let G : TopologicalSpace.Closeds X := ⟨F.carrier \ U x n, F.isClosed.sdiff (hU_mem x n).2⟩
      have hlt : G < F := lt_of_le_of_ne Set.sdiff_subset (fun heq ↦ by
        have hxG : x.val ∈ G.carrier := by rw [heq]; exact hCF x.property
        exact hxG.2 (hU_mem x n).1)
      exact hF_min G hlt
    have : Countable C := hCcnt.to_subtype
    have hbad_cnt : (C ∪ ⋃ x : C, ⋃ n : ℕ, (F.carrier : Set X) \ U x n).Countable :=
      hCcnt.union (countable_iUnion fun x ↦ countable_iUnion fun n ↦ hdiff_cnt x n)
    have hnot_sub : ¬ (F.carrier : Set X) ⊆ C ∪ ⋃ x : C, ⋃ n : ℕ, (F.carrier : Set X) \ U x n :=
      fun hsub ↦ hF_unc (hbad_cnt.mono hsub)
    obtain ⟨y, hyF, hyNot⟩ := not_subset.mp hnot_sub
    refine ⟨y, hyF, fun x hxC ↦ ?_⟩
    have hyx : y ≠ x := fun h ↦ hyNot (Or.inl (h ▸ hxC))
    have hyU : ∀ n, y ∈ U ⟨x, hxC⟩ n := by
      intro n
      by_contra hyn
      exact hyNot (Or.inr (mem_iUnion.mpr ⟨⟨x, hxC⟩, mem_iUnion.mpr ⟨n, hyF, hyn⟩⟩))
    have hxy : SpecLE x y := by
      rw [specLE_iff_forall_isOpen]
      intro V hV hxV
      obtain ⟨n, hnV⟩ := (hU_basis ⟨x, hxC⟩).mem_iff.mp (hV.mem_nhds hxV)
      exact hnV (hyU n)
    exact ⟨hxy, hyx.symm⟩
  let f : OmegaOne → { x : X // x ∈ F.carrier } :=
    wellFounded_lt.fix fun α ih ↦
      let C : Set X := (fun β : Set.Iio α ↦ (ih β.val β.property).val) '' univ
      have hCF : C ⊆ F.carrier := by
        rintro _ ⟨β, -, rfl⟩; exact (ih β.val β.property).property
      have hCcnt : C.Countable := by
        have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_univ.image _
      let h := hstep C hCF hCcnt
      ⟨h.choose, h.choose_spec.1⟩
  have hf_lt : ∀ {α β : OmegaOne}, α < β → SpecLE (f α).val (f β).val ∧ (f α).val ≠ (f β).val := by
    intro α β hαβ
    have hfix : f β =
        let C : Set X := (fun γ : Set.Iio β ↦ (f γ.val).val) '' univ
        have hCF : C ⊆ F.carrier := by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property
        have hCcnt : C.Countable := by
          have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
          exact countable_univ.image _
        let h := hstep C hCF hCcnt
        ⟨h.choose, h.choose_spec.1⟩ := by
      simpa [f] using wellFounded_lt.fix_eq (C := fun _ ↦ { x : X // x ∈ F.carrier }) _ β
    have hspec := (hstep ((fun γ : Set.Iio β ↦ (f γ.val).val) '' univ)
      (by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property)
      (by
        have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
        exact countable_univ.image _)).choose_spec.2
    have hval : (f β).val =
        (hstep ((fun γ : Set.Iio β ↦ (f γ.val).val) '' univ)
          (by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property)
          (by
            have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
            exact countable_univ.image _)).choose := congrArg Subtype.val hfix
    rw [hval]
    exact hspec (f α).val ⟨⟨α, hαβ⟩, trivial, rfl⟩
  have hf_le : ∀ {α β : OmegaOne}, α ≤ β → SpecLE (f α).val (f β).val := by
    intro α β hαβ
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact specLE_refl _
    · exact (hf_lt hlt).1
  let D : Set X := range (fun α : OmegaOne ↦ (f α).val)
  have hD_ne : D.Nonempty := ⟨(f ⊥).val, ⊥, rfl⟩
  have hD_dir : DirectedOn SpecLE D := by
    rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
    exact ⟨(f (max α β)).val, ⟨max α β, rfl⟩, hf_le (le_max_left α β), hf_le (le_max_right α β)⟩
  obtain ⟨s, hsLUB, hsCl⟩ := DSpace.exists_lub_and_mem_closure D hD_ne hD_dir
  obtain ⟨V, hV_mem, hV_basis⟩ := (nhds_basis_opens s).exists_antitone_subbasis
  have hmeet : ∀ n : ℕ, ∃ α : OmegaOne, (f α).val ∈ V n := by
    intro n
    obtain ⟨_, hxV, ⟨α, rfl⟩⟩ := mem_closure_iff.mp hsCl (V n) (hV_mem n).2 (hV_mem n).1
    exact ⟨α, hxV⟩
  choose αs hαs using hmeet
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range αs)
  have hfaV : ∀ n : ℕ, (f α).val ∈ V n := fun n ↦
    specLE_iff_forall_isOpen.mp (hf_le (hα ⟨n, rfl⟩)) (V n) (hV_mem n).2 (hαs n)
  have hs_le_fa : SpecLE s (f α).val := by
    rw [specLE_iff_forall_isOpen]
    intro W hW hsW
    obtain ⟨n, hnW⟩ := hV_basis.mem_iff.mp (hW.mem_nhds hsW)
    exact hnW (hfaV n)
  obtain ⟨γ, hαγ⟩ := exists_gt α
  have hfg_le_s : SpecLE (f γ).val s := hsLUB.1 _ ⟨γ, rfl⟩
  have hfg_le_fa : SpecLE (f γ).val (f α).val := hfg_le_s.trans hs_le_fa
  exact (hf_lt hαγ).2 (SpecLE.antisymm (hf_lt hαγ).1 hfg_le_fa)

/-- TBE-OP-5147: no uncountable Noetherian first-countable $T_0$ $d$-space exists. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF :=
  fun ⟨_, _, hunc, _, _, _, _⟩ ↦ hunc countable_of_noetherian_of_dSpace_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5147
