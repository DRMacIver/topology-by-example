/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Forcing.GenericLSpace.KeepingIteration
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.InclusionRelations
import TopologyByExample.Forcing.CanjarIteration.TracePreservation
import TopologyByExample.Forcing.GenericLSpace.SpecialisingPoset

/-!
# The systems of sequences of nodes in a finite support iteration

The systems of finite sequences of nodes, one for each countable ordinal, form a set in the model.
If a finite support iteration keeps these systems and uses each order in the class of orders which
keep them, then a restricted form of Martin's axiom holds in the final model. This suffices to
exclude Souslin trees and also prepares for further forcing.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs Approximation SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces TopologyByExample.Forcing.GenericLSpace

local notation "Seqs" => finSeqs ZFSet.omega

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S b : ZFSet.{u}}

/-! ### The set of systems -/

/-- The set of the systems of sequences of nodes for all countable ordinals. -/
noncomputable def nodeSystems (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ b ∈ aleph1In V,
      y = ZFSet.pair (objects V S b) (ZFSet.pair (lefts V S b) (rights V S b)))
    (ZFSet.prod (powersetIn V (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V))))
      (ZFSet.prod
        (powersetIn V (ZFSet.prod (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)))
          (ZFSet.prod (aleph1In V) Seqs)))
        (powersetIn V (ZFSet.prod (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)))
          (ZFSet.prod (aleph1In V) Seqs)))))

private theorem prod_mono_left {X X' Z : ZFSet.{u}} (h : X ⊆ X') :
    ZFSet.prod X Z ⊆ ZFSet.prod X' Z := fun z hz ↦ by
  obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨h ha, hc⟩

theorem mem_nodeSystems (h : IsSplittingNodes V S) {y : ZFSet.{u}} : y ∈ nodeSystems V S ↔
    ∃ b ∈ aleph1In V, y = ZFSet.pair (objects V S b) (ZFSet.pair (lefts V S b) (rights V S b)) := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun ⟨b, hb, hy⟩ ↦ ⟨?_, b, hb, hy⟩⟩
  have hA := isApprox h.mem (trans aleph1In_mem hb) h.coherent
  have hX := prod_mem (aleph1In_mem (M := V)) (prod_mem hA.label_mem (finSets_mem (N := V)))
  have hZ := prod_mem hX (prod_mem (aleph1In_mem (M := V)) hA.label_mem)
  have hs : objects V S b ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)) :=
    ZFSet.sep_subset
  subst hy
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hX).mpr ⟨hA.obj_mem, hs⟩,
    ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hZ).mpr ⟨hA.left_mem, fun _ h ↦
      prod_mono_left hs (ZFSet.sep_subset h)⟩, (mem_powersetIn hZ).mpr ⟨hA.right_mem, fun _ h ↦
        prod_mono_left hs (ZFSet.sep_subset h)⟩⟩⟩

/-- A family of triples of sets with definable members is a set in the model. -/
private theorem family_mem {I X Z E₁ E₂ E₃ : ZFSet.{u}} (hI : I ∈ V) (hX : X ∈ V) (hZ : Z ∈ V)
    (h₁ : E₁ ∈ V) (h₂ : E₂ ∈ V) (h₃ : E₃ ∈ V) {f g h : ZFSet.{u} → ZFSet.{u}}
    (hf : ∀ b ∈ I, f b ∈ V ∧ f b ⊆ X ∧ ∀ o ∈ X, o ∈ f b ↔ ZFSet.pair b o ∈ E₁)
    (hg : ∀ b ∈ I, g b ∈ V ∧ g b ⊆ Z ∧ ∀ o ∈ Z, o ∈ g b ↔ ZFSet.pair b o ∈ E₂)
    (hh : ∀ b ∈ I, h b ∈ V ∧ h b ⊆ Z ∧ ∀ o ∈ Z, o ∈ h b ↔ ZFSet.pair b o ∈ E₃) :
    ZFSet.sep (fun y ↦ ∃ b ∈ I, y = ZFSet.pair (f b) (ZFSet.pair (g b) (h b)))
      (ZFSet.prod (powersetIn V X) (ZFSet.prod (powersetIn V Z) (powersetIn V Z))) ∈ V := by
  have hPX := powersetIn_mem hX
  have hPZ := powersetIn_mem hZ
  have hm {D : ZFSet.{u}} (hD : D ∈ V) {a : ZFSet.{u}} : a ∈ powersetIn V D ↔ a ∈ V ∧ a ⊆ D :=
    mem_powersetIn hD
  have hD := prod_mem hPX (prod_mem hPZ hPZ)
  have key : ZFSet.sep (fun y ↦ ∃ b ∈ I, ∃ U ∈ powersetIn V X, ∃ A ∈ powersetIn V Z,
      ∃ P ∈ powersetIn V Z, y = ZFSet.pair U (ZFSet.pair A P) ∧
        (∀ o ∈ X, o ∈ U ↔ ZFSet.pair b o ∈ E₁) ∧ (∀ o ∈ Z, o ∈ A ↔ ZFSet.pair b o ∈ E₂) ∧
          ∀ o ∈ Z, o ∈ P ↔ ZFSet.pair b o ∈ E₃)
      (ZFSet.prod (powersetIn V X) (ZFSet.prod (powersetIn V Z) (powersetIn V Z))) ∈ V := by
    refine sep_mem_of_definable ?_ hD
    generalize powersetIn V X = PX at hPX ⊢
    generalize powersetIn V Z = PZ at hPZ ⊢
    zfdef
  have hext {D U U' E b : ZFSet.{u}} (hU : U ⊆ D) (hU' : U' ⊆ D)
      (h : ∀ o ∈ D, o ∈ U ↔ ZFSet.pair b o ∈ E) (h' : ∀ o ∈ D, o ∈ U' ↔ ZFSet.pair b o ∈ E) :
      U = U' := ZFSet.ext fun o ↦ ⟨fun ho ↦ (h' o (hU ho)).mpr ((h o (hU ho)).mp ho),
        fun ho ↦ (h o (hU' ho)).mpr ((h' o (hU' ho)).mp ho)⟩
  convert key using 1
  ext y
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
  constructor
  · rintro rfl
    exact ⟨_, (hm hX).mpr ⟨(hf b hb).1, (hf b hb).2.1⟩, _, (hm hZ).mpr ⟨(hg b hb).1, (hg b hb).2.1⟩,
      _, (hm hZ).mpr ⟨(hh b hb).1, (hh b hb).2.1⟩, rfl, (hf b hb).2.2, (hg b hb).2.2,
        (hh b hb).2.2⟩
  · rintro ⟨U, hU, A, hA, P, hP, rfl, h1, h2, h3⟩
    rw [hext ((hm hX).mp hU).2 (hf b hb).2.1 h1 (hf b hb).2.2,
      hext ((hm hZ).mp hA).2 (hg b hb).2.1 h2 (hg b hb).2.2,
      hext ((hm hZ).mp hP).2 (hh b hb).2.1 h3 (hh b hb).2.2]

/-- The set of the systems belongs to the model. -/
theorem nodeSystems_mem (h : IsSplittingNodes V S) : nodeSystems V S ∈ V := by
  have hSd := definable_tr h.mem
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hF := finSets_mem (N := V)
  have hs : (Seqs : ZFSet.{u}) ∈ V := finSeqs_mem_of_mem hω
  have hX := prod_mem hW (prod_mem hs hF)
  have hZ := prod_mem hX (prod_mem hW hs)
  have hT := prod_mem hW hs
  -- the relations between an ordinal and a member of its system are definable
  obtain ⟨Ob, hOb, hOe⟩ : ∃ Ob : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V Ob ∧
      ∀ b o, Ob b o ↔ o ∈ objects V S b := by
    refine ⟨_, ?_, fun b o ↦ ZFSet.mem_sep.symm⟩
    unfold Apart Same
    generalize ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)) = X at hX ⊢
    zfdef [hSd]
  have hZe {b z : ZFSet.{u}} : z ∈ ZFSet.prod (objects V S b) (ZFSet.prod (aleph1In V) Seqs) ↔
      ∃ a ∈ ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)),
        ∃ c ∈ ZFSet.prod (aleph1In V) Seqs, z = ZFSet.pair a c ∧ Ob b a := by
    rw [ZFSet.mem_prod]
    exact ⟨fun ⟨a, ha, c, hc, h⟩ ↦ ⟨a, ZFSet.sep_subset ha, c, hc, h, (hOe b a).mpr ha⟩,
      fun ⟨a, _, c, hc, h, ha⟩ ↦ ⟨a, (hOe b a).mp ha, c, hc, h⟩⟩
  have h₁ : ZFSet.pairSep (fun b o ↦ o ∈ objects V S b) (aleph1In V)
      (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V))) ∈ V :=
    pairSep_mem (P := fun b o ↦ o ∈ objects V S b) (hOb.of_iff fun _ _ ↦ hOe _ _) hW hX
  have hE {o b : ZFSet.{u}} (hb : b ∈ aleph1In V) (ho : o ∈ ZFSet.prod (aleph1In V)
      (ZFSet.prod Seqs (finSets V))) : o ∈ objects V S b ↔ ZFSet.pair b o ∈ ZFSet.pairSep
        (fun b o ↦ o ∈ objects V S b) (aleph1In V)
          (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V))) := by
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ ⟨hb, ho, h⟩, fun h ↦ h.2.2⟩
  have h₂ : ZFSet.pairSep (fun b o ↦ o ∈ lefts V S b) (aleph1In V)
      (ZFSet.prod (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)))
        (ZFSet.prod (aleph1In V) Seqs)) ∈ V :=
    pairSep_mem (P := fun b o ↦ o ∈ lefts V S b) (by
      unfold lefts SameDom Same
      simp only [ZFSet.mem_sep, hZe]
      generalize ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)) = X at hX ⊢
      generalize ZFSet.prod (aleph1In V) Seqs = T at hT ⊢
      zfdef [hSd, hOb]) hW hZ
  have h₃ : ZFSet.pairSep (fun b o ↦ o ∈ rights V S b) (aleph1In V)
      (ZFSet.prod (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)))
        (ZFSet.prod (aleph1In V) Seqs)) ∈ V :=
    pairSep_mem (P := fun b o ↦ o ∈ rights V S b) (by
      unfold rights SameDom Same
      simp only [ZFSet.mem_sep, hZe]
      generalize ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)) = X at hX ⊢
      generalize ZFSet.prod (aleph1In V) Seqs = T at hT ⊢
      zfdef [hSd, hOb]) hW hZ
  have hA {b} (hb : b ∈ aleph1In V) := isApprox h.mem (trans aleph1In_mem hb) h.coherent
  have hOX {b : ZFSet.{u}} : objects V S b ⊆
      ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)) := ZFSet.sep_subset
  exact family_mem hW hX hZ h₁ h₂ h₃ (fun b hb ↦ ⟨(hA hb).obj_mem, hOX, fun o ho ↦ hE hb ho⟩)
    (fun b hb ↦ ⟨(hA hb).left_mem, fun _ h ↦ prod_mono_left hOX (ZFSet.sep_subset h), fun o ho ↦ by
      rw [pair_mem_pairSep]
      exact ⟨fun h ↦ ⟨hb, ho, h⟩, fun h ↦ h.2.2⟩⟩)
    fun b hb ↦ ⟨(hA hb).right_mem, fun _ h ↦ prod_mono_left hOX (ZFSet.sep_subset h), fun o ho ↦ by
      rw [pair_mem_pairSep]
      exact ⟨fun h ↦ ⟨hb, ho, h⟩, fun h ↦ h.2.2⟩⟩

/-- The members of a triple in the set of systems. -/
theorem exists_of_mem_nodeSystems (h : IsSplittingNodes V S) {U A P : ZFSet.{u}}
    (hy : ZFSet.pair U (ZFSet.pair A P) ∈ nodeSystems V S) :
    ∃ b ∈ aleph1In V, U = objects V S b ∧ A = lefts V S b ∧ P = rights V S b := by
  obtain ⟨b, hb, he⟩ := (mem_nodeSystems h).mp hy
  obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
  exact ⟨b, hb, h1, h2, h3⟩

theorem isSystems_nodeSystems (h : IsSplittingNodes V S) :
    IsSystems V Seqs (nodeSystems V S) where
  mem_label := finSeqs_mem_of_mem omega_mem
  mem := nodeSystems_mem h
  shape y hy := by
    obtain ⟨b, -, rfl⟩ := (mem_nodeSystems h).mp hy
    exact ⟨_, _, _, rfl⟩
  approx U A P hy := by
    obtain ⟨b, hb, rfl, rfl, rfl⟩ := exists_of_mem_nodeSystems h hy
    exact ⟨_, isApprox h.mem (trans aleph1In_mem hb) h.coherent⟩

theorem allTight_nodeSystems (h : IsSplittingNodes V S) (hg : IsGroundNodes V S) :
    AllTight V Seqs (nodeSystems V S) := fun U A P hy ↦ by
  obtain ⟨b, hb, rfl, rfl, rfl⟩ := exists_of_mem_nodeSystems h hy
  exact hg.tight b hb

/-- The splitting nodes still have tight systems. Martin's axiom holds for small ccc posets
with uniform families which keep these systems. -/
structure NodeMartin (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop where
  splitting : IsSplittingNodes V S
  tight : ∀ b ∈ aleph1In V, IsTight V Seqs (objects V S b) (lefts V S b) (rights V S b)
  filters : ∀ Q : ForcingPoset V, HasCCC V Q → HasUniformFamilies V Q →
    (∀ b ∈ aleph1In V, KeepsSystem Q Seqs (objects V S b) (lefts V S b) (rights V S b)) →
    HasInjectionIn V Q.P (aleph1In V) → HasFiltersFor V Q (aleph1In V)

/-- Specialising a Souslin tree is one of the posets covered by the axiom. -/
theorem NodeMartin.not_existsBinarySouslinTreeIn (h : NodeMartin V S) :
    ¬ ExistsBinarySouslinTreeIn V := by
  rintro ⟨T, hT, hST⟩
  have hD : IsCopyData V S T (inclusionOn T) :=
    ⟨h.splitting, isThinTree_of_souslin hT hST hT fun _ h ↦ h, h.tight⟩
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := exists_not_filter_specialisingPoset hT hST
  obtain ⟨H, hH, hHP, -, -, hdir, hm⟩ := h.filters (specialisingPoset _ hT)
    (hasCCC_specialisingPoset hT hST)
    (hasCountableTraces_specialisingPoset hT hST).hasUniformFamilies
    (fun _ hb ↦ keepsSystem_specialisingPoset hT hD hb)
    (CoherentTree.hasInjectionIn_colourPoset (souslinTree_empty_and_inj hT hST).2) 𝒟 h𝒟 h𝒟i h𝒟d
  exact hno H hH hHP hdir hm

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- The iteration gives Martin's axiom for small ccc orders with uniform families which keep
the systems of sequences of nodes. -/
theorem KeepsSystems.nodeMartin
    (hB : B.KeepsSystems Seqs (nodeSystems M.carrier S)) (h : IsSplittingNodes M.carrier S)
    (hg : IsGroundNodes M.carrier S)
    (hhit : B.SchedulesNames InClass (ZFSet.pair Seqs (nodeSystems M.carrier S)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    NodeMartin (M.extend _ hG).carrier S := by
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hY := isSystems_nodeSystems h
  have ht := allTight_nodeSystems h hg
  have htG := hB.allTight hY ht B.index_top hG
  refine ⟨h.mono hs h1, fun b hb ↦ ?_, fun Q hc hu hk hi D hD ↦ ?_⟩
  · rw [objects_congr h1, lefts_congr h1, rights_congr h1]
    exact htG _ _ _ ((mem_nodeSystems h).mpr ⟨b, h1 ▸ hb, rfl⟩)
  · refine hB.exists_filter hY ht hhit hG hi hc hu (fun U A P hy ↦ ?_) hD
    obtain ⟨b, hb, rfl, rfl, rfl⟩ := exists_of_mem_nodeSystems h hy
    rw [← objects_congr h1, ← lefts_congr h1, ← rights_congr h1]
    exact hk b (h1.symm ▸ hb)

/-- **Souslin's hypothesis.** If the iteration keeps the systems of sequences of nodes and uses each
name for an order in the class, then the final model has no Souslin tree. -/
theorem KeepsSystems.not_existsBinarySouslinTreeIn
    (hB : B.KeepsSystems Seqs (nodeSystems M.carrier S)) (h : IsSplittingNodes M.carrier S)
    (hg : IsGroundNodes M.carrier S)
    (hhit : B.SchedulesNames InClass (ZFSet.pair Seqs (nodeSystems M.carrier S)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  (hB.nodeMartin h hg hhit hG).not_existsBinarySouslinTreeIn

end Book

/-- **Compact L-spaces from catching.** Suppose that the nodes of a model `V` keep their systems
tight in an extension `W` with the same `ω₁`, and that the pairs of numbers which fit the tasks
still catch the columns in `W`. Then the nodes give a compact L-space in `W`. -/
theorem isLSpaceNodes_of_catches (hg : IsGroundNodes V S) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V)
    (ht : IsTight W Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅))
    {p : ZFSet.{u}} (hp : p ∈ V) (hpt : IsTasks V (finSets V) p)
    (hc : ∀ e ∈ aleph1In V, ∃ F ∈ V, IsExhaustion V F e ∧ Catches (aleph1In V)
      (fitRows S (aleph1In V) ZFSet.omega F (finSets V) p e) (starts V ∅) W) :
    IsLSpaceNodes W (aleph1In W) ZFSet.omega S := by
  have hF := finSets_mem (N := W)
  have hin {a : ZFSet.{u}} (ha : a ∈ W) (hf : FinPart W (aleph1In W) ZFSet.omega a) :
      a ∈ finSets W := (finPart_iff ha).mp hf
  have hco := hg.nodes.coherent
  have htw := hg.twin
  rw [← h1] at hco htw
  refine ⟨hco, h1.symm ▸ hg.nodes.active, fun e he ↦ ?_, fun E hE hEa hEu i _ ↦ ?_⟩
  · obtain ⟨F, hFV, hFe, h⟩ := hc e (h1 ▸ he)
    refine reading_of_catches (hVW hg.mem) (hVW hFV) (hVW finSets_mem) (hVW hp) he
      (hFe.mono_model h1) (hpt.mono hVW h1) (E := starts V ∅) (fun c hc ↦ ?_) (h1.symm ▸ h)
    obtain ⟨n, hn, -, h, -⟩ := (ZFSet.mem_sep.mp hc).2
    exact ⟨n, hn, h⟩
  · rw [← objects_congr h1, ← lefts_congr h1, ← rights_congr h1] at ht
    obtain ⟨d, hd, n, hn, a, ha, d', hd', n', hn', a', ha', h⟩ := linked_of_isTight (hVW hg.mem)
      hco htw ht (i := i) hE (fun d hd n hn a ha h ↦ (hEa d hd n hn a (trans hF ha) h).2)
      fun b hb ↦ by
        obtain ⟨d, hd, n, hn, a, ha, hbd, h⟩ := hEu b hb
        exact ⟨d, hd, n, hn, a, hin ha (hEa d hd n hn a ha h).1, hbd, h⟩
    exact ⟨d, hd, n, hn, a, trans hF ha, d', hd', n', hn', a', trans hF ha', h⟩

/-- Forget the specified system of nodes to obtain the compact L-space principle. -/
theorem compactLSpaceIn_of_catches (hg : IsGroundNodes V S) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V)
    (ht : IsTight W Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅))
    {p : ZFSet.{u}} (hp : p ∈ V) (hpt : IsTasks V (finSets V) p)
    (hc : ∀ e ∈ aleph1In V, ∃ F ∈ V, IsExhaustion V F e ∧ Catches (aleph1In V)
      (fitRows S (aleph1In V) ZFSet.omega F (finSets V) p e) (starts V ∅) W) :
    CompactLSpaceIn W :=
  ⟨S, hVW hg.mem, isLSpaceNodes_of_catches hg hVW h1 ht hp hpt hc⟩

end TopologyByExample.Forcing
