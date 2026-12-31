/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarNodes.Book
public import TopologyByExample.Forcing.CanjarNodes.Traces
public import TopologyByExample.Forcing.CanjarQSet.Iteration
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.PnRows.QSet
import TopologyByExample.Forcing.PnRows.RowSouslin

/-!
# The cardinal invariants of the mixed Canjar iteration

The order destroying a Souslin tree has countable traces and thus preserves
the labelled family. At each appearance of the empty relation the iteration
therefore adds an unsplit real.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration PnRows Runs

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A : ZFSet.{u}} {B : Book M}
  {P : Set ZFSet.{u} → ZFSet.{u} → Prop}

/-- The labelled family is still unbounded at every stage. -/
theorem TaskBook.unbounded (h : TaskBook B d (addsCanjar M d A)) (t : Input M₀ M d A)
    {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j) (h0 : ∅ ∈ d.F)
    (hFc : IsCountableIn M.carrier d.F)
    (hu : LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
  have hw := omega_mem (M := M.carrier)
  have hic := isCountableIn_prod (prod_mem hw hw) t.data.F
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) hFc
  refine unbounded_extend (B := B) t.data t.index hj hJ h0 hic t.mem t.inc ?_ hu α
  intro β hβ K hK
  obtain ⟨F, -, h'⟩ := h.stage β hβ
  have hz := h' K hK
  by_cases hn : Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False
      (M.extend _ hK).carrier (B.listed (B.index_lt hβ) F K)
  · rw [hz.use hn]
    obtain ⟨c, hc, e, he, -, ⟨hl, -⟩ | ⟨hfalse, -⟩⟩ := hn
    · exact .inl ⟨c, hc, e, he, hl⟩
    · exact hfalse.elim
  refine .inr (.inr fun hu' ↦ ?_)
  by_cases hs : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
      (B.listed (B.index_lt hβ) F K)
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hr : B.rel hβ K ∈ (M.extend _ hK).carrier := fsEvalRel_mem_ext
      (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain B.func hβ)
        (genericSet_mem_genericExtension _ hK.toIsFilter)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
    have hc := hz.ccc
    have hsub' := hz.subset
    have ht : CountableTraces (aleph1In M.carrier) (B.rel hβ K) := (hz.destroy hs).1
    have hi := t.inc
    rw [← h1] at hi hu' hc ht hsub' ⊢
    exact keep_of_countableTraces hr hsub' hc ht (hsub t.data.F) (hFc.in_larger_model hsub)
      (hsub t.data.Z) (hsub t.mem) hi hu'
  exact (hz.add hs hn hu').keep

/-- The empty proposal gives cofinally many stages with the chosen forcing. -/
theorem TaskBook.late_choice (h : TaskBook B d P) (hw : d.W = aleph1In M.carrier)
    (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      P (M.extend _ hK).carrier (B.rel hα K) := by
  obtain ⟨F, hF, he⟩ := exists_constant_name (M := M) (empty_mem _) (ZFSet.empty_subset _)
  obtain ⟨α, hα, hγα, h'⟩ := h.late F hF γ hγ
  refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
  have hk := h' K hK
  rw [he B _ _ K hK] at hk
  exact hk.add (not_isSouslinOrder_of_one fun _ ↦ ZFSet.notMem_empty _)
    (fun ⟨_, _, _, _, hp, _⟩ ↦ ZFSet.notMem_empty _
      (hp.refl ∅ (hw ▸ omega_subset_aleph1In ZFSet.omega_zero)))

/-- There is no splitting family of size `ℵ₁` in the final extension. -/
theorem TaskBook.largeSplitting (h : TaskBook B d (addsCanjar M d A)) (t : Input M₀ M d A)
    (hunb : ∀ α, ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  refine not_splitting (B := B) (Q := {∅})
    (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (fun γ hγ ↦ ?_) hG
  obtain ⟨α, hα, hγα, h'⟩ := h.late_choice t.index γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (h' K hK (hunb _ _ K hK)).stage⟩

/-- The final extension contains no Souslin tree. -/
theorem TaskBook.noTree (h : TaskBook B d P)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_destroys B h.good (fun F hF γ hγ ↦ by
    obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).destroy⟩) hG

/-- Bookkeeping of values yields the instances for the `Q`-set argument. -/
theorem TaskBook.ready_of_data (h : TaskBook B d P) (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hsub : M₀.carrier ⊆ M.carrier)
    (hl : d.Z = powersetIn M₀.carrier ZFSet.omega) (hf : d.F = finSubsetsIn M₀.carrier ZFSet.omega)
    (h1 : aleph1In M.carrier = aleph1In M₀.carrier) (hch : CHIn M₀.carrier) :
    B.Ready d ∅ False := by
  have hw := omega_mem (M := M₀.carrier)
  refine ⟨hd, hW, ?_, ?_, ?_, empty_mem _, ?_⟩
  · rw [hl, h1]
    exact HasInjectionIn.in_larger_model hch hsub
  · rw [hl]
    exact (mem_powersetIn hw).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  · rw [hf]
    exact empty_mem_finSubsetsIn hw
  · intro F hF γ hγ hn
    obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).use (hn α hα hγα K hK)⟩

/-- Specialisation to a labelled Canjar family. -/
theorem TaskBook.ready (h : TaskBook B d P) (t : Input M₀ M d A)
    (h1 : aleph1In M.carrier = aleph1In M₀.carrier) (hch : CHIn M₀.carrier) :
    B.Ready d ∅ False :=
  h.ready_of_data t.data t.index t.sub t.labels t.finite h1 hch

end TopologyByExample.Forcing.CanjarQSet
