/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Axioms.LeafBundle001
public import TopologyByExample.Spaces.FilippovDisk
import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Sequence.Nodes
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Tall.Transfer
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
public import TopologyByExample.Forcing.OpenColouring.Avoiding
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.LongMixedTower.WideParam
import TopologyByExample.Forcing.Iteration.FiniteSupport.CentredStages
import TopologyByExample.Forcing.Preservation.Continuum
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.LabelCovers.Definable
public import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal

/-!
# A nonmetrizable perfectly normal locally connected compactum under MA and ¬CH

Following Kunen's *Locally connected HL compacta*, §§2–3, we work in countable
transitive models. We replace a destructive ccc poset by a preserving ccc poset
adding an uncountable antichain to it. The iteration preserves countably many
open graphs on a ground-model Luzin set. These graphs describe first differences
in binary sequences. A convergent series turns their joint goodness in the final
model into a weakly Luzin subset of the plane for the Filippov construction.

The bookkeeping and topology adapt parts of Tall.Book, Tall.Filters and
TwistedDisk.{Local,Normal} by Codex under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1018

open Forcing Forcing.TransitiveModel Forcing.Tall

universe u

variable {N : Set ZFSet.{u}} {S W R D X E T B : ZFSet.{u}}

/-- An order preserves a family of graphs if every unbounded family of tagged conditions
has a compatible pair of conditions whose tags are joined by a graph edge. -/
@[expose] public def Protects (N : Set ZFSet.{u}) (S W R : ZFSet.{u}) : Prop :=
  ∀ B ∈ S, ∀ F ∈ N,
    (∀ ξ ∈ W, ∃ α ∈ W, ξ ∈ α ∧ ∃ p ∈ W, ZFSet.pair α p ∈ F) →
    ∃ α ∈ W, ∃ p ∈ W, ∃ β ∈ W, ∃ q ∈ W,
      ZFSet.pair α p ∈ F ∧ ZFSet.pair β q ∈ F ∧ ZFSet.pair α β ∈ B ∧ Meets W R p q

private theorem protects_formula (s w r : ℕ) : PureFormula
    (fun (N : Set ZFSet.{u}) ρ ↦ Protects N (ρ s) (ρ w) (ρ r)) := by
  have h1 := PureDelta0.ball.{u} (w + 2) (.bex (w + 3)
    (.and (.mem 1 0) (.bex (w + 4) (.pair_mem 1 0 3))))
  have h2 := PureDelta0.bex.{u} (w + 2) (.bex (w + 3) (.bex (w + 4) (.bex (w + 5)
    (.and (.pair_mem 3 2 4) (.and (.pair_mem 1 0 4) (.and (.pair_mem 3 1 5)
      (pureDelta0_meets (w + 6) (r + 6) 2 0)))))))
  exact .ball s (.all (h1.imp h2).toPureFormula)

/-- An edge of the graph is witnessed by a basic edge covered by the neighbourhood
indices of the two vertices. -/
@[expose] public def Presented (W B E T : ZFSet.{u}) : Prop :=
  ∀ α ∈ W, ∀ β ∈ W, ZFSet.pair α β ∈ B →
    ∀ a, ZFSet.pair α a ∈ T → ∀ b, ZFSet.pair β b ∈ T → ∃ e ∈ E, e ⊆ a ∪ b

/-- A table violating the preservation condition supplies an unbounded set of tagged
conditions with no compatible pair across an edge. -/
public theorem Protects.hits [TransitiveModel N] (h : Protects N S W R)
    (hW : W ∈ N) (hR : R ∈ N) (hT : T ∈ N) (hB : B ∈ S) (hp : Presented W B E T)
    (hs : R ⊆ ZFSet.prod W W)
    (htr : ∀ x y z, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R) :
    HitsBelow N W R X E T W := by
  intro Y hY _ _ hd
  by_contra hbad
  let F := ZFSet.pairSep (fun α p ↦ ∃ a ∈ ran T, ZFSet.pair α a ∈ T ∧
    ∀ r ∈ W, ZFSet.pair r p ∈ R → ∀ i ∈ a, ZFSet.pair r i ∉ Y) W W
  have ht := ran_mem hT
  have hF : F ∈ N := pairSep_mem (by zfdef) hW hW
  obtain ⟨α, hα, p, _, β, hβ, q, _, ha, hb, he, r, hr, hrp, hrq⟩ := h B hB F hF
    fun ξ hξ ↦ by
      by_contra hno
      refine hbad ⟨ξ, hξ, fun γ hγ hlt a ha p hp ↦ ?_⟩
      by_contra hn
      exact hno ⟨γ, hγ, hlt, p, hp, pair_mem_pairSep.mpr
        ⟨hγ, hp, a, mem_ran.mpr ⟨γ, ha⟩, ha, fun r _ hr i hi hri ↦ hn ⟨r, hr, i, hi, hri⟩⟩⟩
  obtain ⟨_, _, a, _, ha, hfa⟩ := pair_mem_pairSep.mp ha
  obtain ⟨_, _, b, _, hb, hfb⟩ := pair_mem_pairSep.mp hb
  obtain ⟨e, he, hab⟩ := hp α hα β hβ he a ha b hb
  obtain ⟨s, hsr, i, hi, hsi⟩ := hd r hr e he
  have hsw := (ZFSet.pair_mem_prod.mp (hs hsr)).1
  rcases ZFSet.mem_union.mp (hab hi) with hi | hi
  · exact hfa s hsw (htr _ _ _ hsr hrp) i hi hsi
  · exact hfb s hsw (htr _ _ _ hsr hrq) i hi hsi

private theorem full_hits [TransitiveModel N] (hW : W ∈ N) (hX : X ∈ N) (h0 : ∅ ∈ W)
    (hh : EventuallyHits N X E T W) :
    HitsBelow N W (ZFSet.prod W W) X E T W := by
  intro Y hY hYs _ hd
  have hD : ZFSet.sep (fun i ↦ ∃ p ∈ W, ZFSet.pair p i ∈ Y) X ∈ N :=
    sep_mem_of_definable (by zfdef) hX
  obtain ⟨ξ, hξ, h⟩ := hh _ hD ZFSet.sep_subset fun e he ↦ by
    obtain ⟨p, hp, i, hi, hpi⟩ := hd ∅ h0 e he
    exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hYs hpi)).2,
      p, (ZFSet.pair_mem_prod.mp hp).1, hpi⟩⟩
  refine ⟨ξ, hξ, fun η hη hξη a ha p hp ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := h η hη hξη a ha
  obtain ⟨_, q, hq, hqi⟩ := ZFSet.mem_sep.mp h
  exact ⟨q, ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, i, hi, hqi⟩

/-- A preserving order carrying a name for an unbounded antichain of the proposal. -/
@[expose] public def Replacement (N : Set ZFSet.{u}) (S W D R : ZFSet.{u}) : Prop :=
  (∀ z ∈ R, ∃ a ∈ W, ∃ b ∈ W, z = ZFSet.pair a b) ∧ Accept N W W R ∧ Protects N S W R ∧
    ∃ A ∈ N, ∃ e ∈ N, IsCliqueMap W A R e ∧
      ∀ a ∈ W, ∀ b ∈ W, ZFSet.pair a b ∈ A → ¬ Meets W D a b

private theorem accept_def (w r : ℕ) :
    PureFormula (fun (N : Set ZFSet.{u}) ρ ↦ Accept N (ρ w) (ρ w) (ρ r)) :=
  accept_formula.reindex (fun | 1 => r | _ => w)

private theorem replacement_formula (s w d r : ℕ) : PureFormula
    (fun (N : Set ZFSet.{u}) ρ ↦ Replacement N (ρ s) (ρ w) (ρ d) (ρ r)) := by
  have hc := isCliqueMap_def.{u}.reindex
    (fun | 0 => w + 2 | 1 => 1 | 2 => r + 2 | _ => 0)
  have hi := PureDelta0.ball.{u} (w + 2) (.ball (w + 3) (.imp (.pair_mem 1 0 3)
    (pureDelta0_meets (w + 4) (d + 4) 1 0).not))
  exact .and (PureDelta0.ball r (.bex (w + 1) (.bex (w + 2) (.isPair 1 0 2)))).toPureFormula
    (.and (accept_def w r) (.and (protects_formula s w r) (.ex (.ex (hc.and hi).toPureFormula))))

private def Task (N : Set ZFSet.{u}) (S W D R : ZFSet.{u}) : Prop :=
  ((Accept N W W D ∧ Protects N S W D) ∧ R = D) ∨
    (¬ (Accept N W W D ∧ Protects N S W D) ∧
      (Replacement N S W D R ∨ ((¬ ∃ P ∈ N, Replacement N S W D P) ∧
        ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R)))

private theorem task_formula :
    PureFormula (fun (N : Set ZFSet.{u}) ρ ↦ Task N (ρ 3) (ρ 2) (ρ 1) (ρ 0)) := by
  have h := (accept_def.{u} 2 1).and (protects_formula 3 2 1)
  exact .or (.and h (PureDelta0.eq 0 1).toPureFormula)
    (.and h.not (.or (replacement_formula 3 2 1 0) (.and (replacement_formula 4 3 2 0).ex.not
      (PureDelta0.ball 2 (.ball 3 (.pair_mem 1 0 2))).toPureFormula)))

private theorem Task.self (h : Task N S W D R) : Uses N W W R R := by
  rcases h with ⟨⟨ha, _⟩, rfl⟩ | ⟨_, hr | ⟨_, ht⟩⟩
  · exact .inl ⟨ha, rfl⟩
  · exact .inl ⟨hr.2.1, rfl⟩
  by_cases ha : Accept N W W R
  · exact .inl ⟨ha, rfl⟩
  exact .inr ⟨ha, ht⟩

private theorem Task.passes (h : Task N S W D R) (hs : R ⊆ ZFSet.prod W W) :
    Protects N S W R ∨ R = ZFSet.prod W W := by
  rcases h with ⟨⟨_, hp⟩, rfl⟩ | ⟨_, hr | ⟨_, ht⟩⟩
  · exact .inl hp
  · exact .inl hr.2.2.1
  refine .inr (ZFSet.ext fun z ↦ ⟨fun hz ↦ hs hz, fun hz ↦ ?_⟩)
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ht a ha b hb

section

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- The order at every stage is chosen according to the preservation rule. -/
private def Run (I : FSFrame M.carrier) (S : ZFSet.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα) ∧
    ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Task (M.extend _ hK).carrier S I.W
      (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))
      (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))

private theorem exists_run (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      Run I S hb hbf raw := by
  refine I.exists_param_book task_formula hS hr hrf ?_ ?_
  · intro book hb hbf α hα hc h
    refine stage (raw := book) hα hc fun K hK ↦ ?_
    rw [← hW]
    exact (Task.self (h K hK))
  intro book hb hbf α hα _ K hK
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let N := (M.extend _ hK).carrier
  let D := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
  have hD : D ∈ N := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  by_cases h : Accept N I.W I.W D ∧ Protects N S I.W D
  · exact ⟨D, hD, nameValue_subset, Or.inl ⟨h, rfl⟩⟩
  by_cases h' : ∃ P ∈ N, Replacement N S I.W D P
  · obtain ⟨P, hP, hp⟩ := h'
    exact ⟨P, hP, fun z hz ↦ ZFSet.mem_prod.mpr (hp.1 z hz), .inr ⟨h, .inl hp⟩⟩
  exact ⟨_, prod_mem (hs I.W_mem) (hs I.W_mem), subset_rfl, .inr
    ⟨h, .inr ⟨h', fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩⟩

private theorem Run.toBook (h : Run I S hb hbf raw) (hW : I.W = aleph1In M.carrier) :
    Tall.Book I hb hbf book := by
  intro α hα
  refine ⟨(h α hα).1, fun K hK ↦ ?_⟩
  rw [← hW]
  exact ((h α hα).2 K hK).self

variable [I.AllPreorders]

private theorem Run.policy (h : Run I S hb hbf raw) (hW : I.W = aleph1In M.carrier) :
    Policy I hb hbf raw (fun N R ↦ Accept N I.W I.W R ∧ Protects N S I.W R) :=
  ⟨(h.toBook hW).ccc, fun α hα ↦ (h α hα).1, fun _ ↦ (h.toBook hW).good,
    fun α hα K hK ha ↦ (((h α hα).2 K hK).resolve_right fun hn ↦ hn.1 ha).2⟩

private theorem Run.hits (h : Run I S hb hbf raw) (hW : I.W = aleph1In M.carrier)
    (hX : X ∈ M.carrier) (hc : IsCountableIn M.carrier X) (hE : E ∈ M.carrier)
    (hT : T ∈ M.carrier) (hB : B ∈ S) (hp : Presented I.W B E T)
    (h0 : EventuallyHits M.carrier X E T I.W)
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallyHits (M.extend _ hG).carrier X E T I.W := by
  have hccc := (h.policy hW).all_ccc
  have he : I.W = aleph1In (M.extend _ hG).carrier :=
    hW.trans (ccc_aleph1In_eq M _ (hccc α hα) hG).symm
  refine I.eventuallyHits (hb := hb) (hbf := hbf) (E := fun _ : Unit ↦ E)
    (T := fun _ ↦ T) hα (fun γ hγ _ ↦ hccc γ hγ) hG hX hc (fun _ ↦ hE) (fun _ ↦ hT)
    I.W_mem (hW.symm ▸ isOrdinal_aleph1In) ?_ (fun _ ↦ h0) ?_ ()
  · rw [he]
    intro K hK hc hs
    obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 hK hs hc
    exact ⟨β, hβ, fun _ hx ↦ h _ hx⟩
  intro β hβ _ hg hK hh _
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ) hg hK
  rcases (((h β hβ).2 _ hK).passes nameValue_subset) with ha | ha
  · exact ha.hits (hs I.W_mem) Q.le_mem (hs hT) hB hp nameValue_subset
      (fun _ _ _ h₁ h₂ ↦ Q.le_trans h₁ h₂)
  rw [ha]
  exact full_hits (hs I.W_mem) (hs hX) I.zero (hh ())

private theorem Run.rows (h : Run I S hb hbf raw) (hW : I.W = aleph1In M.carrier)
    (hl : Tall.Long I) (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (hstep : ∀ α, ∀ hα : α ∈ I.L, ∀ D ∈ (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier,
      D ⊆ ZFSet.prod I.W I.W →
      Accept (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier I.W I.W D →
      ¬ Protects (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier S I.W D →
      ∃ R ∈ (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier,
        Replacement (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier S I.W D R) :
    Rows (M.extend _ hG).carrier I.W I.W := by
  intro D hD hDs ha E hE hEs hd
  have hpo := h.policy hW
  obtain ⟨β, hβ, hDβ⟩ := hpo.early hl hG hD hDs
  obtain ⟨γ, hγ, hEγ⟩ := hpo.early hl hG hE hEs
  have hKβ := I.isGeneric_stage hb hbf hβ hG
  obtain ⟨F, hF, hFc, hFe⟩ := I.exists_name_of_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (hpo.before_ccc β hβ) hKβ hDβ hDs
  obtain ⟨α, hα, hβα, hγα, he⟩ : ∃ α ∈ I.L, β ∈ α ∧ γ ∈ α ∧ apply raw α = F := by
    rcases (I.L_ord.mem hβ).subset_total (I.L_ord.mem hγ) with hs | hs
    · obtain ⟨α, hα, hγα, he⟩ := hhit F hF γ hγ
      exact ⟨α, hα, (I.L_ord.mem hβ).mem_of_subset_of_mem (I.L_ord.mem hα) hs hγα, hγα, he⟩
    obtain ⟨α, hα, hβα, he⟩ := hhit F hF β hβ
    exact ⟨α, hα, hβα, (I.L_ord.mem hγ).mem_of_subset_of_mem (I.L_ord.mem hα) hs hβα, he⟩
  have hK := I.isGeneric_stage hb hbf hα hG
  have hDK := stage_mono hG hβ hα hβα hDβ
  have hEK := stage_mono hG hγ hα hγα hEγ
  have hread : I.eval (apply raw α) (genericSet (I.before hb hbf hα) (I.res G α)) = D := by
    rw [he, ← hFe]
    ext z
    refine mem_nameValue.trans (Iff.trans ?_ mem_nameValue.symm)
    refine and_congr_right fun hz ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
    rw [mem_genericSet hK.subset, mem_genericSet hKβ.subset]
    exact ⟨fun h ↦ ⟨h.1, hFc z hz hp⟩, fun h ↦ ⟨h.1,
      I.conds_mono (trans I.L_mem hβ) (trans I.L_mem hα)
        ((I.L_ord.mem hα).isTransitive _ hβα) h.2⟩⟩
  have hKN := I.stage_subset_final hb hbf hα hG
  have hak := ha.restrict hKN
  let R := I.eval (apply book α) (genericSet (I.before hb hbf hα) (I.res G α))
  obtain ⟨H, hH, hHs, hdir, hmeet⟩ := I.exists_stage_filter hb hbf hα
    (hpo.good α hα) hG (R := R) rfl
  have hu : Task _ S I.W _ R := (h α hα).2 _ hK
  rw [hread] at hu
  have h1 := (ccc_aleph1In_eq M _ (hpo.before_ccc _ hα) hK).trans hW.symm
  rcases hu with ⟨_, heq⟩ | ⟨hn, hr | ⟨hnr, _⟩⟩
  · rw [← heq] at hd ⊢
    refine ⟨H, hH, hHs, hdir, fun i hi ↦ ?_⟩
    have hWK : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
    have hiK := trans hWK hi
    have hY : ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ E) I.W ∈ (M.extend _ hK).carrier :=
      sep_mem_of_definable (by zfdef) hWK
    obtain ⟨x, hx, hy⟩ := hmeet _ hY fun y hy ↦ by
      obtain ⟨z, hz, hiz, hzy⟩ := hd i hi y hy
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, hiz⟩, hz, hzy⟩
    exact ⟨x, hx, (ZFSet.mem_sep.mp hy).2⟩
  · obtain ⟨_, _, _, A, _, e, heK, hmap, hi⟩ := hr
    have h1' := (ccc_aleph1In_eq M _ hpo.ccc hG).trans hW.symm
    obtain ⟨Y, hY, hYs, hy, hh⟩ := IsCliqueMap.exists_clique hKN (h1'.trans h1.symm)
      (A := A) (R := R) (h1.symm ▸ hmap) heK hH (h1.symm ▸ hHs) hdir
      (by rw [h1]; exact hmeet)
    obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hY hy
    rw [h1'] at hYs hfi
    exact (ha.2.2.2 Y hY hYs (fun a ha b hb hne ↦
      hi a (hYs ha) b (hYs hb) (hh a ha b hb hne)) f hf hfi).elim
  · exact (hnr (hstep α hα D hDK hDs hak (fun hp ↦ hn ⟨hak, hp⟩))).elim

end

/-- Every unbounded set of indices in the model contains an edge. -/
@[expose] public def GoodIn (N : Set ZFSet.{u}) (W B : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, A ⊆ W → (∀ ξ ∈ W, ∃ α ∈ A, ξ ∈ α) → ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ B

/-- A presentation of the graph by basic open sets in a countable base. Each vertex has
one set of neighbourhood indices. Each edge of the base includes a pair of indices whose
rectangle is contained in the graph. -/
public structure Code (W B X E T : ZFSet.{u}) : Prop where
  forward : Presented W B E T
  total : ∀ α ∈ W, ∃ a, ZFSet.pair α a ∈ T ∧
    ∀ b, ZFSet.pair α b ∈ T → b = a
  reverse : ∀ e ∈ E, ∃ i ∈ e, i ∈ X ∧ ∃ j ∈ e, j ∈ X ∧
    ∀ α ∈ W, ∀ β ∈ W, ∀ a, ZFSet.pair α a ∈ T → ∀ b, ZFSet.pair β b ∈ T →
      i ∈ a → j ∈ b → ZFSet.pair α β ∈ B

/-- Goodness is equivalent to eventual hitting of all covers of the basic edges. -/
public theorem Code.good_iff [TransitiveModel N] (h : Code W B X E T)
    (hW : W ∈ N) (hX : X ∈ N) (hT : T ∈ N) :
    GoodIn N W B ↔ EventuallyHits N X E T W := by
  have ht := ran_mem hT
  constructor
  · intro hg D hD _ hd
    by_contra hn
    let A := ZFSet.sep (fun α ↦ ∃ a ∈ ran T, ZFSet.pair α a ∈ T ∧ ∀ i ∈ a, i ∉ D) W
    have hA : A ∈ N := sep_mem_of_definable (by zfdef) hW
    obtain ⟨α, ha, β, hb, hab⟩ := hg A hA ZFSet.sep_subset fun ξ hξ ↦ by
      by_contra hc
      refine hn ⟨ξ, hξ, fun α hα hlt a ha ↦ ?_⟩
      by_contra hh
      exact hc ⟨α, ZFSet.mem_sep.mpr ⟨hα, a, mem_ran.mpr ⟨α, ha⟩, ha,
        fun i hi hD ↦ hh ⟨i, hi, hD⟩⟩, hlt⟩
    obtain ⟨hα, a, _, ha, haa⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨hβ, b, _, hb, hbb⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨e, he, hes⟩ := h.forward α hα β hβ hab a ha b hb
    obtain ⟨i, hi, hiD⟩ := hd e he
    exact (ZFSet.mem_union.mp (hes hi)).elim (fun hi ↦ haa i hi hiD) fun hi ↦ hbb i hi hiD
  intro hh A hA hs hu
  by_contra hn
  let D := ZFSet.sep (fun i ↦ ∀ α ∈ A, ∀ a ∈ ran T, ZFSet.pair α a ∈ T → i ∉ a) X
  have hD : D ∈ N := sep_mem_of_definable (by zfdef) hX
  obtain ⟨ξ, hξ, hh⟩ := hh D hD ZFSet.sep_subset fun e he ↦ by
    obtain ⟨i, hi, hix, j, hj, hjx, hr⟩ := h.reverse e he
    by_cases hic : ∃ α ∈ A, ∃ a ∈ ran T, ZFSet.pair α a ∈ T ∧ i ∈ a
    · obtain ⟨α, hα, a, _, ha, hia⟩ := hic
      exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨hjx, fun β hβ b _ hb hjb ↦
        hn ⟨α, hα, β, hβ, hr α (hs hα) β (hs hβ) a ha b hb hia hjb⟩⟩⟩
    exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨hix, fun α hα a ha ht hi ↦ hic ⟨α, hα, a, ha, ht, hi⟩⟩⟩
  obtain ⟨α, hα, hlt⟩ := hu ξ hξ
  obtain ⟨a, ha, _⟩ := h.total α (hs hα)
  obtain ⟨i, hi, hid⟩ := hh α (hs hα) hlt a ha
  exact (ZFSet.mem_sep.mp hid).2 α hα a (mem_ran.mpr ⟨α, ha⟩) ha hi

/-- A stage satisfying CH can neutralize each acceptable destructive preorder. -/
@[expose] public def CanReplace (N : Set ZFSet.{u}) (W S : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, D ⊆ ZFSet.prod W W → Accept N W W D → ¬ Protects N S W D →
    ∃ R ∈ N, Replacement N S W D R

private noncomputable abbrev frame1 (M : CTM.{u}) : FSFrame M.carrier :=
  FSFrame.allPreorders aleph1In_mem aleph2In_mem isOrdinal_aleph2In zero_mem_aleph1

private theorem long1 (M : CTM.{u}) : Tall.Long (frame1 M) :=
  ⟨isLimitOrdinal_aleph2In, isCardinalIn_aleph1In, omega_subset_aleph1In,
    fun _ hK hi hs ↦ exists_bound_of_hasInjectionIn_aleph1_aleph2 hK hs hi⟩

/-- Kunen's iteration. Given the one-step replacement lemma under CH, the iteration
preserves all the specified open graphs and forces Martin's axiom at ℵ₁ with continuum ℵ₂. -/
public theorem iteration (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hS : S ∈ M.carrier)
    (hcodes : ∀ B ∈ S, ∃ X ∈ M.carrier, IsCountableIn M.carrier X ∧
      ∃ E ∈ M.carrier, ∃ T ∈ M.carrier, Code (aleph1In M.carrier) B X E T)
    (hg : ∀ B ∈ S, GoodIn M.carrier (aleph1In M.carrier) B)
    (hreplace : ∀ K : CTM.{u}, M.carrier ⊆ K.carrier →
      aleph1In K.carrier = aleph1In M.carrier → CHIn K.carrier →
      (∀ B ∈ S, GoodIn K.carrier (aleph1In M.carrier) B) →
      CanReplace K.carrier (aleph1In M.carrier) S) :
    ∃ N : CTM.{u}, M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ∀ B ∈ S, GoodIn N.carrier (aleph1In N.carrier) B := by
  let I := frame1 M
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_fsBookkeeping_of_gch hGCH
  obtain ⟨book, hb, hbf, h⟩ := exists_run (I := I) rfl hS hr hrf
  have hpo := h.policy rfl
  have keep {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
      (hG : IsGeneric (I.poset book hb hbf α hα) G) :
      ∀ B ∈ S, GoodIn (M.extend _ hG).carrier I.W B := by
    intro B hB
    obtain ⟨X, hX, hc, E, hE, T, hT, hcode⟩ := hcodes B hB
    have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    exact (hcode.good_iff (hs I.W_mem) (hs hX) (hs hT)).mpr (h.hits rfl hX hc hE hT hB
      hcode.forward ((hcode.good_iff I.W_mem hX hT).mp (hg B hB)) hα hG)
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  have h1 := ccc_aleph1In_eq M P hpo.ccc hG
  have hma : MartinAxiomAleph1In (M.extend P hG).carrier := by
    apply Rows.martin
    rw [h1]
    refine h.rows rfl (long1 M) hhit hG ?_
    intro α hα
    have hK := I.isGeneric_stage hb hbf hα hG
    have h1K := ccc_aleph1In_eq M _ (hpo.before_ccc α hα) hK
    refine hreplace (M.extend _ hK) (subset_genericExtension _ hK.one_mem) h1K ?_
      (keep (ZFSet.mem_insert_of_mem _ hα) hK)
    change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
    rw [h1K]
    exact ch_ccc_powerset_omega_bound M _ (hpo.before_ccc α hα) aleph1In_mem omega_subset_aleph1In
      (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (hasInjectionIn_fsDomain_aleph1 hα) hK
  exact ⟨M.extend P hG, subset_genericExtension _ hG.one_mem, h1, hma,
    continuumEqAleph2In_of_ccc hCH hpo.ccc hasInjectionIn_fsDomain_aleph2 hG
      (fun hc ↦ chIn_implies_not_martinAxiomAleph1In hc hma),
    by rw [h1]; exact keep (ZFSet.mem_insert _ _) hG⟩


section Blocker

variable [TransitiveModel N] {P g : ZFSet.{u}}

/-- A family of finite sets with compatible members along each protected graph. -/
@[expose] public def Tagged (N : Set ZFSet.{u}) (W S P : ZFSet.{u}) : Prop :=
  ∀ B ∈ S, ∀ F ∈ N, (∀ ξ ∈ W, ∃ α ∈ W, ξ ∈ α ∧ ∃ p ∈ P, ZFSet.pair α p ∈ F) →
    ∃ α ∈ W, ∃ p ∈ P, ∃ β ∈ W, ∃ q ∈ P,
      ZFSet.pair α p ∈ F ∧ ZFSet.pair β q ∈ F ∧ ZFSet.pair α β ∈ B ∧ p ∪ q ∈ P

private theorem Tagged.ccc (hp : Tagged N (aleph1In N) S P)
    (hB : B ∈ S) (hir : ∀ α ∈ aleph1In N, ZFSet.pair α α ∉ B)
    {L : ZFSet.{u}} (hL : L ∈ N) (hs : L ⊆ P) (ht : ∀ p ∈ P, ∀ q ∈ L, q ⊆ p → p ∈ L)
    {o : ZFSet.{u}} (ho : o ∈ L) (hle : ∀ p ∈ L, o ⊆ p) :
    HasCCC N (supersetPoset hL ho hle) := by
  intro A hA ha
  by_contra hu
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  obtain ⟨α, hα, p, _, β, hβ, q, _, h1, h2, he, hpq⟩ := hp B hB f hf fun ξ hξ ↦ by
    have ht := succ_mem_aleph1 hξ
    exact ⟨_, ht, ZFSet.mem_insert _ _, _, hs (ha.1 (apply_mem_codomain hi.1 ht)),
      pair_apply_mem_of_isFunc hi.1 ht⟩
  have hpA := (ZFSet.pair_mem_prod.mp (hi.1.1 h1)).2
  have hqA := (ZFSet.pair_mem_prod.mp (hi.1.1 h2)).2
  have hne : p ≠ q := by
    rintro rfl
    exact hir α hα (hi.2 α hα β hβ p hpA h1 h2 ▸ he)
  have hsp : p ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hsq : q ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hLpq := ht _ hpq _ (ha.1 hpA) hsp
  exact ha.2 p hpA q hqA hne ⟨_, hLpq, supersetPoset_le.mpr ⟨hLpq, ha.1 hpA, hsp⟩,
    supersetPoset_le.mpr ⟨hLpq, ha.1 hqA, hsq⟩⟩

private theorem Tagged.pull (hp : Tagged N (aleph1In N) S P)
    (hP : P ∈ N) {L : ZFSet.{u}} (hs : L ⊆ P) (ht : ∀ p ∈ P, ∀ q ∈ L, q ⊆ p → p ∈ L)
    {π : ZFSet.{u}} (hπ : π ∈ N) (hf : ZFSet.IsFunc (aleph1In N) L π)
    (hsu : ∀ p ∈ L, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hle : ∀ a ∈ aleph1In N, ∀ b ∈ aleph1In N, apply π b ⊆ apply π a → ZFSet.pair a b ∈ R) :
    Protects N S (aleph1In N) R := by
  intro B hB F hF hu
  have hW := aleph1In_mem (M := N)
  let Y := ZFSet.pairSep (fun α p ↦ ∃ x ∈ aleph1In N, ZFSet.pair α x ∈ F ∧ apply π x = p)
    (aleph1In N) P
  have hY : Y ∈ N := pairSep_mem (by zfdef) hW hP
  obtain ⟨α, hα, p, _, β, hβ, q, _, hay, hby, he, hpq⟩ := hp B hB Y hY fun ξ hξ ↦ by
    obtain ⟨α, hα, hlt, a, ha, h⟩ := hu ξ hξ
    have hpa := hs (apply_mem_codomain hf ha)
    exact ⟨α, hα, hlt, _, hpa, pair_mem_pairSep.mpr ⟨hα, hpa, a, ha, h, rfl⟩⟩
  obtain ⟨_, _, a, ha, hfa, rfl⟩ := pair_mem_pairSep.mp hay
  obtain ⟨_, _, b, hb, hfb, rfl⟩ := pair_mem_pairSep.mp hby
  obtain ⟨c, hc, hcp⟩ := hsu _ (ht _ hpq _ (apply_mem_codomain hf ha) fun _ h ↦
    ZFSet.mem_union.mpr (.inl h))
  refine ⟨α, hα, a, ha, β, hβ, b, hb, hfa, hfb, he, c, hc, hle c hc a ha ?_, hle c hc b hb ?_⟩
  · rw [hcp]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · rw [hcp]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- A ccc order with unboundedly many possible labels has a condition below which
arbitrarily high labels are dense. -/
public theorem unbounded_below (Q : ForcingPoset N) (hc : HasCCC N Q)
    {L : ZFSet.{u} → ZFSet.{u} → Prop} (hL : Definable2 N L)
    (hu : ∀ γ ∈ aleph1In N, ∃ p ∈ Q.P, ∃ δ ∈ aleph1In N, γ ∈ δ ∧ L p δ)
    (hm : ∀ p ∈ Q.P, ∀ q ∈ Q.P, Q.Le q p → ∀ δ ∈ aleph1In N, L p δ → L q δ) :
    ∃ r ∈ Q.P, ∀ p ∈ Q.P, Q.Le p r → ∀ γ ∈ aleph1In N,
      ∃ q ∈ Q.P, Q.Le q p ∧ ∃ δ ∈ aleph1In N, γ ∈ δ ∧ L q δ := by
  have hO := aleph1In_mem (M := N)
  have hP := Q.P_mem
  have he := definable_le Q
  let Bd (p γ : ZFSet.{u}) : Prop := ∀ q ∈ Q.P, Q.Le q p → ∀ δ ∈ aleph1In N, γ ∈ δ → ¬ L q δ
  have hBd : Definable2 N Bd := by unfold Bd; zfdef [hL, he]
  let U := ZFSet.sep (fun p ↦ ∃ γ ∈ aleph1In N, Bd p γ) Q.P
  have hU : U ∈ N := sep_mem_of_definable (by zfdef [hBd]) hP
  obtain ⟨A, hA, hs, hmax⟩ := exists_max_antichain_in_subset Q hU ZFSet.sep_subset
  obtain ⟨hAN, ha⟩ := (mem_antichainsIn Q).mp hA
  obtain ⟨γ, hγ, hhi⟩ := exists_countable_bound hAN (hc A hAN ha) hBd fun p hp ↦
    (ZFSet.mem_sep.mp (hs hp)).2
  obtain ⟨r, hr, δ, hδ, hγδ, hl⟩ := hu γ hγ
  refine ⟨r, hr, fun p hp hpr ξ hξ ↦ ?_⟩
  by_contra hn
  have hpU : p ∈ U := ZFSet.mem_sep.mpr ⟨hp, ξ, hξ, fun q hq hqp β hβ hlt hqβ ↦
    hn ⟨q, hq, hqp, β, hβ, hlt, hqβ⟩⟩
  obtain ⟨a, ha, q, hq, hqp, hqa⟩ := hmax p hpU
  obtain ⟨β, hβ, hb⟩ := hhi a ha
  exact hb q hq hqa δ hδ (mem_aleph1In_trans hδ hβ hγδ)
    (hm r hr q hq (hqp.trans hpr) δ hδ hl)

/-- Transfer a family of finite cliques carrying labels in the proposal to a replacement
order on the first uncountable ordinal, strengthening the empty condition if necessary. -/
public theorem Tagged.replacement (hp : Tagged N (aleph1In N) S P) (hP : P ∈ N)
    (hD : D ∈ N) (hB : B ∈ S) (hir : ∀ α ∈ aleph1In N, ZFSet.pair α α ∉ B)
    (hfin : P ⊆ finSubsetsIn N (aleph1In N)) (h0 : ∅ ∈ P)
    (hg : g ∈ N) (hu : ∀ γ ∈ aleph1In N, ∃ p ∈ P, ∃ δ ∈ aleph1In N,
      γ ∈ δ ∧ ∃ i ∈ p, ZFSet.pair i δ ∈ g)
    (hi : ∀ p ∈ P, ∀ i ∈ p, ∀ j ∈ p, ∀ a ∈ aleph1In N, ∀ b ∈ aleph1In N,
      ZFSet.pair i a ∈ g → ZFSet.pair j b ∈ g → a ≠ b → ¬ Meets (aleph1In N) D a b) :
    ∃ R ∈ N, Replacement N S (aleph1In N) D R := by
  have hW := aleph1In_mem (M := N)
  let Q := supersetPoset hP h0 fun p _ ↦ ZFSet.empty_subset p
  have hc : HasCCC N Q := hp.ccc hB hir hP subset_rfl (fun _ h _ _ _ ↦ h) _ _
  let Label (p δ : ZFSet.{u}) := ∃ i ∈ p, ZFSet.pair i δ ∈ g
  obtain ⟨r, hr, hd⟩ := unbounded_below Q hc (L := Label) (by unfold Label; zfdef)
    hu fun p _ q _ hqp δ _ ⟨i, hi, h⟩ ↦ ⟨i, (supersetPoset_le.mp hqp).2.2 hi, h⟩
  have hrN := trans hP hr
  let L := ZFSet.sep (fun p ↦ r ⊆ p) P
  have hL : L ∈ N := sep_mem_of_definable (by zfdef) hP
  have ht : ∀ p ∈ P, ∀ q ∈ L, q ⊆ p → p ∈ L :=
    fun _ hp _ hq hs ↦ ZFSet.mem_sep.mpr ⟨hp, (ZFSet.mem_sep.mp hq).2.trans hs⟩
  let Q' := supersetPoset hL (ZFSet.mem_sep.mpr ⟨hr, subset_rfl⟩)
    fun _ hp ↦ (ZFSet.mem_sep.mp hp).2
  have hc' : HasCCC N Q' := hp.ccc hB hir hL ZFSet.sep_subset ht _ _
  have hs' : HasInjectionIn N Q'.P (aleph1In N) :=
    hasInjectionIn_trans hL (finSubsetsIn_mem hW) hW
      (hasInjectionIn_of_subset hL (ZFSet.sep_subset.trans hfin))
      (hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_of_subset hW subset_rfl))
  obtain ⟨π, hπ, R, hR, hπf, hπ0, hπs, hRs, hRπ, _⟩ :=
    Forcing.Book.exists_isCccOrder Q' hs' hc'
  have hπL {a} (ha : a ∈ aleph1In N) : apply π a ∈ L := apply_mem_codomain hπf ha
  have hle (a) (ha : a ∈ aleph1In N) (b) (hb : b ∈ aleph1In N) :
      ZFSet.pair a b ∈ R ↔ apply π b ⊆ apply π a :=
    (hRπ a ha b hb).trans (supersetPoset_le.trans
      ((and_iff_right (hπL ha)).trans (and_iff_right (hπL hb))))
  let A := ZFSet.pairSep (fun a b ↦ ¬ Meets (aleph1In N) D a b) (aleph1In N) (aleph1In N)
  have hA : A ∈ N := pairSep_mem (by unfold Meets; zfdef) hW hW
  let e := ZFSet.pairSep (fun a δ ↦ Label (apply π a) δ) (aleph1In N) (aleph1In N)
  have he : e ∈ N := pairSep_mem (by unfold Label; zfdef) hW hW
  refine ⟨R, hR, fun _ hz ↦ ZFSet.mem_prod.mp (hRs hz), pulls_accept Q' hc' R π hπ hπf hπ0
    hπs hRπ, hp.pull hP ZFSet.sep_subset ht hπ hπf hπs (fun a ha b hb ↦ (hle a ha b hb).mpr),
    A, hA, e, he, ⟨?_, ?_, ?_⟩, fun _ _ _ _ h ↦ (pair_mem_pairSep.mp h).2.2⟩
  · intro a ha b hb hab δ hδ he
    obtain ⟨_, _, i, hi, h⟩ := pair_mem_pairSep.mp he
    exact pair_mem_pairSep.mpr ⟨ha, hδ, i, (hle a ha b hb).mp hab hi, h⟩
  · intro x hx a ha b hb he hf hne
    obtain ⟨_, _, i, hix, hia⟩ := pair_mem_pairSep.mp he
    obtain ⟨_, _, j, hjx, hjb⟩ := pair_mem_pairSep.mp hf
    exact pair_mem_pairSep.mpr ⟨ha, hb, hi _ (ZFSet.mem_sep.mp (hπL hx)).1 i hix j hjx
      a ha b hb hia hjb hne⟩
  · intro a ha γ hγ
    obtain ⟨hpP, hrp⟩ := ZFSet.mem_sep.mp (hπL ha)
    obtain ⟨q, hq, hqp, δ, hδ, hlt, hh⟩ := hd _ hpP
      (supersetPoset_le.mpr ⟨hpP, hr, hrp⟩) γ hγ
    have hs := (supersetPoset_le.mp hqp).2.2
    obtain ⟨b, hb, rfl⟩ := hπs q (ht q hq _ (hπL ha) hs)
    exact ⟨b, hb, (hle b hb a ha).mpr hs, δ, hδ, hlt, pair_mem_pairSep.mpr ⟨hb, hδ, hh⟩⟩

/-- A relation of tags to conditions whose compatible pairs never have adjacent tags. -/
public structure Dangerous (W B D F : ZFSet.{u}) : Prop where
  high : ∀ γ ∈ W, ∃ α ∈ W, γ ∈ α ∧ ∃ p ∈ W, ZFSet.pair α p ∈ F
  lower : ∀ α ∈ W, ∀ p ∈ W, ∀ q ∈ W, ZFSet.pair α p ∈ F → ZFSet.pair q p ∈ D →
    ZFSet.pair α q ∈ F
  free : ∀ α ∈ W, ∀ p ∈ W, ∀ β ∈ W, ∀ q ∈ W, ZFSet.pair α p ∈ F → ZFSet.pair β q ∈ F →
    ZFSet.pair α β ∈ B → ¬ Meets W D p q

variable {F C : ZFSet.{u}}

private theorem dangerous_of_failure (hD : D ∈ N)
    (ha : Accept N (aleph1In N) (aleph1In N) D)
    (hn : ¬ Protects N S (aleph1In N) D) :
    ∃ B ∈ S, ∃ F ∈ N, Dangerous (aleph1In N) B D F := by
  unfold Protects at hn
  push Not at hn
  obtain ⟨B, hB, Y, hY, hu, h⟩ := hn
  have hW := aleph1In_mem (M := N)
  let F := ZFSet.pairSep (fun α p ↦ ∃ q ∈ aleph1In N, ZFSet.pair α q ∈ Y ∧ ZFSet.pair p q ∈ D)
    (aleph1In N) (aleph1In N)
  have hf : F ∈ N := pairSep_mem (by zfdef) hW hW
  refine ⟨B, hB, F, hf, ?_, ?_, ?_⟩
  · intro γ hγ
    obtain ⟨α, hα, hlt, p, hp, h⟩ := hu γ hγ
    exact ⟨α, hα, hlt, p, hp, pair_mem_pairSep.mpr ⟨hα, hp, p, hp, h, ha.1 _ hp⟩⟩
  · intro α hα p hp q hq h1 h2
    obtain ⟨_, _, r, hr, h3, h4⟩ := pair_mem_pairSep.mp h1
    exact pair_mem_pairSep.mpr ⟨hα, hq, r, hr, h3, ha.2.2.1 q hq p hp r hr h2 h4⟩
  · intro α hα p hp β hβ q hq h1 h2 he hm
    obtain ⟨_, _, a, ha', h3, h4⟩ := pair_mem_pairSep.mp h1
    obtain ⟨_, _, b, hb, h5, h6⟩ := pair_mem_pairSep.mp h2
    obtain ⟨r, hr, hrp, hrq⟩ := hm
    exact h α hα a ha' β hβ b hb h3 h5 he
      ⟨r, hr, ha.2.2.1 r hr p hp a ha' hrp h4, ha.2.2.1 r hr q hq b hb hrq h6⟩

private theorem Dangerous.bounded (h : Dangerous (aleph1In N) B D F) (hF : F ∈ N)
    (ha : Accept N (aleph1In N) (aleph1In N) D) (hg : GoodIn N (aleph1In N) B)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) :
    ∃ ξ ∈ aleph1In N, ∀ α ∈ aleph1In N, ξ ∈ α →
      ∀ p ∈ aleph1In N, ZFSet.pair α p ∈ F → γ ∈ p := by
  have hW := aleph1In_mem (M := N)
  have hs := succ_mem_aleph1 hγ
  let Small (p ξ : ZFSet.{u}) := ∀ α ∈ aleph1In N, ξ ∈ α → ZFSet.pair α p ∉ F
  have hd : Definable2 N Small := by unfold Small; zfdef
  obtain ⟨ξ, hξ, hbound⟩ := exists_countable_bound (trans hW hs)
    (isCountableIn_of_mem_aleph1In hs) hd fun p hp ↦ by
      have hpW := mem_aleph1_trans hp hs
      have hpN := trans hW hpW
      have hA : ZFSet.sep (fun α ↦ ZFSet.pair α p ∈ F) (aleph1In N) ∈ N :=
        sep_mem_of_definable (by zfdef) hW
      by_contra hn
      obtain ⟨α, hα, β, hβ, he⟩ := hg _ hA ZFSet.sep_subset fun ξ hξ ↦ by
        by_contra hno
        exact hn ⟨ξ, hξ, fun α hα hlt hf ↦ hno ⟨α, ZFSet.mem_sep.mpr ⟨hα, hf⟩, hlt⟩⟩
      obtain ⟨hα, hf⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨hβ, hf'⟩ := ZFSet.mem_sep.mp hβ
      exact h.free α hα p hpW β hβ p hpW hf hf' he ⟨p, hpW, ha.1 _ hpW, ha.1 _ hpW⟩
  refine ⟨ξ, hξ, fun α hα hlt p hp hf ↦ ?_⟩
  by_contra hno
  have hp' : p ∈ insert γ γ := by
    rcases lt_trichotomy_aleph1 hp hγ with h | rfl | h
    exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, (hno h).elim]
  obtain ⟨ζ, hζ, hh⟩ := hbound p hp'
  exact hh α hα (mem_aleph1In_trans hα hζ hlt) hf

private theorem Dangerous.fresh (h : Dangerous (aleph1In N) B D F) (hF : F ∈ N)
    (hD : D ∈ N) (hs : D ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (ha : Accept N (aleph1In N) (aleph1In N) D) (hg : GoodIn N (aleph1In N) B)
    (hu : ∀ γ ∈ aleph1In N, ∃ δ ∈ C, γ ∈ δ ∧ δ ∈ aleph1In N)
    (γ) (hγ : γ ∈ aleph1In N) :
    ∃ α ∈ aleph1In N, ∃ β ∈ aleph1In N, ∃ p ∈ aleph1In N,
      γ ∈ α ∧ γ ∈ p ∧ (∃ δ ∈ C, α ∈ δ ∧ δ ∈ β) ∧ ZFSet.pair α p ∈ F ∧ ZFSet.pair β p ∈ F := by
  have hW := aleph1In_mem (M := N)
  have h0 := zero_mem_aleph1 (M := N)
  let Q : ForcingPoset N := {
    P := aleph1In N
    le := D
    one := ∅
    P_mem := hW
    le_mem := hD
    one_mem := empty_mem _
    one_mem_P := h0
    le_subset := hs
    le_refl := ha.1
    le_trans := fun a b c hab hbc ↦ ha.2.2.1 a (ZFSet.pair_mem_prod.mp (hs hab)).1
      b (ZFSet.pair_mem_prod.mp (hs hab)).2 c (ZFSet.pair_mem_prod.mp (hs hbc)).2 hab hbc
    le_one := fun p hp ↦ ha.2.1 p hp ∅ h0 rfl }
  have hc : HasCCC N Q := by
    intro A hA hanti
    by_contra hn
    obtain ⟨f, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hn
    exact ha.2.2.2 A hA hanti.1 hanti.2 f hf hi
  obtain ⟨r, hr, hd⟩ := unbounded_below Q hc (L := fun p α ↦ ZFSet.pair α p ∈ F)
    (by zfdef) (fun ξ hξ ↦ by
      obtain ⟨α, hα, hlt, p, hp, hf⟩ := h.high ξ hξ
      exact ⟨p, hp, α, hα, hlt, hf⟩)
    fun p hp q hq hqp α hα hf ↦ h.lower α hα p hp q hq hf hqp
  obtain ⟨ξ, hξ, hb⟩ := h.bounded hF ha hg hγ
  obtain ⟨η, hη, h1, h2⟩ : ∃ η ∈ aleph1In N, ξ ⊆ η ∧ γ ⊆ η := by
    rcases (isOrdinal_aleph1In.mem hξ).subset_total (isOrdinal_aleph1In.mem hγ) with h | h
    exacts [⟨γ, hγ, h, subset_rfl⟩, ⟨ξ, hξ, subset_rfl, h⟩]
  obtain ⟨q, hq, hqr, α, hα, hηα, hqα⟩ := hd r hr (.refl hr) η hη
  obtain ⟨δ, hδ, hαδ, hδW⟩ := hu α hα
  obtain ⟨p, hp, hpq, β, hβ, hδβ, hβp⟩ := hd q hq hqr δ hδW
  have hpα := h.lower α hα q hq p hp hqα hpq
  exact ⟨α, hα, β, hβ, p, hp,
    (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hα) h2 hηα,
    hb α hα ((isOrdinal_aleph1In.mem hξ).mem_of_subset_of_mem
      (isOrdinal_aleph1In.mem hα) h1 hηα) p hp hpα, ⟨δ, hδ, hαδ, hδβ⟩, hpα, hβp⟩


/-- Two sequences whose interleaving has successive terms separated by members of C. -/
public structure SeparatedPairs (W C x y : ZFSet.{u}) : Prop where
  left : ZFSet.IsFunc W W x
  right : ZFSet.IsFunc W W y
  within : ∀ i ∈ W, ∃ δ ∈ C, apply x i ∈ δ ∧ δ ∈ apply y i
  across : ∀ i ∈ W, ∀ j ∈ W, i ∈ j → ∃ δ ∈ C, apply y i ∈ δ ∧ δ ∈ apply x j

private theorem Dangerous.sequence (h : Dangerous (aleph1In N) B D F) (hF : F ∈ N)
    (hD : D ∈ N) (hs : D ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (ha : Accept N (aleph1In N) (aleph1In N) D) (hg : GoodIn N (aleph1In N) B)
    (hC : C ∈ N) (hu : ∀ γ ∈ aleph1In N, ∃ δ ∈ C, γ ∈ δ ∧ δ ∈ aleph1In N) :
    ∃ x ∈ N, ∃ y ∈ N, ∃ g ∈ N, SeparatedPairs (aleph1In N) C x y ∧
      ZFSet.IsFunc (aleph1In N) (aleph1In N) g ∧ ∀ i ∈ aleph1In N,
        i ∈ apply g i ∧ ZFSet.pair (apply x i) (apply g i) ∈ F ∧
          ZFSet.pair (apply y i) (apply g i) ∈ F := by
  let W := aleph1In N
  have hW := aleph1In_mem (M := N)
  have h0 := zero_mem_aleph1 (M := N)
  let A := ZFSet.prod W (ZFSet.prod W W)
  have hA : A ∈ N := prod_mem hW (prod_mem hW hW)
  have hA0 : ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ A :=
    ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩⟩
  let Behind (v γ : ZFSet.{u}) := ∀ β ∈ W, ∀ t ∈ ZFSet.prod W W, v = ZFSet.pair β t → β ∈ γ
  have hWW := prod_mem hW hW
  have hbeh : Definable2 N Behind := by unfold Behind W; zfdef
  let Step (i r v : ZFSet.{u}) := ∃ α ∈ W, ∃ β ∈ W, ∃ p ∈ W,
    v = ZFSet.pair β (ZFSet.pair α p) ∧ i ∈ p ∧ ZFSet.pair α p ∈ F ∧ ZFSet.pair β p ∈ F ∧
    (∃ δ ∈ C, α ∈ δ ∧ δ ∈ β) ∧ ∃ δ ∈ C, δ ∈ α ∧ ∀ j ∈ i, Behind (apply r j) δ
  have hstep : Definable3 N Step := by unfold Step W; zfdef [hbeh]
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step hW isOrdinal_aleph1In hA hA0 hstep
    fun i hi r hr hrF _ ↦ by
      have hiN := trans hW hi
      obtain ⟨γ, hγ, ht⟩ := exists_countable_bound hiN (isCountableIn_of_mem_aleph1In hi)
        (R := fun j γ ↦ Behind (apply r j) γ) (by zfdef [hbeh]) fun j hj ↦ by
          obtain ⟨β, hβ, t, _, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hrF hj)
          exact ⟨_, succ_mem_aleph1 hβ, fun β' _ t' _ he' ↦
            (ZFSet.pair_inj.mp (he.symm.trans he')).1 ▸ ZFSet.mem_insert _ _⟩
      obtain ⟨k, hk, h1, h2⟩ : ∃ k ∈ W, i ⊆ k ∧ γ ⊆ k := by
        rcases (isOrdinal_aleph1In.mem hi).subset_total (isOrdinal_aleph1In.mem hγ) with h | h
        exacts [⟨γ, hγ, h, subset_rfl⟩, ⟨i, hi, subset_rfl, h⟩]
      obtain ⟨δ, hδ, hkδ, hδW⟩ := hu k hk
      obtain ⟨α, hα, β, hβ, p, hp, hδα, hδp, hsep, hαp, hβp⟩ :=
        h.fresh hF hD hs ha hg hu δ hδW
      have hiδ := (isOrdinal_aleph1In.mem hi).mem_of_subset_of_mem
        (isOrdinal_aleph1In.mem hδW) h1 hkδ
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨hα, hp⟩⟩, α, hα,
        β, hβ, p, hp, rfl, mem_aleph1In_trans hp hiδ hδp, hαp, hβp, hsep, δ, hδ, hδα,
        fun j hj β' hβ' t ht' he ↦ ?_⟩
      obtain ⟨z, hz, hb⟩ := ht j hj
      exact mem_aleph1In_trans hδW (hb _ hβ' t ht' he)
        (mem_aleph1In_trans hδW hz ((isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem
          (isOrdinal_aleph1In.mem hδW) h2 hkδ))
  obtain ⟨hfN, hff⟩ := (mem_funsIn hW hA).mp hf
  obtain ⟨y, hy, hyf, hys⟩ := exists_selector_of_definable hW hW
    (P := fun i b ↦ ∃ a ∈ W, ∃ p ∈ W, apply f i = ZFSet.pair b (ZFSet.pair a p))
    (by unfold W; zfdef) fun i hi ↦ by
      obtain ⟨a, ha, b, hb, p, hp, he, _⟩ := hfs i hi
      exact ⟨b, hb, a, ha, p, hp, he⟩
  obtain ⟨x, hx, hxf, hxs⟩ := exists_selector_of_definable hW hW
    (P := fun i a ↦ ∃ p ∈ W, apply f i = ZFSet.pair (apply y i) (ZFSet.pair a p))
    (by unfold W; zfdef) hys
  obtain ⟨g, hgN, hgf, hgs⟩ := exists_selector_of_definable hW hW
    (P := fun i p ↦ apply f i = ZFSet.pair (apply y i) (ZFSet.pair (apply x i) p))
    (by zfdef) hxs
  have props (i) (hi : i ∈ W) : i ∈ apply g i ∧ ZFSet.pair (apply x i) (apply g i) ∈ F ∧
      ZFSet.pair (apply y i) (apply g i) ∈ F ∧
      (∃ δ ∈ C, apply x i ∈ δ ∧ δ ∈ apply y i) ∧ ∃ δ ∈ C, δ ∈ apply x i ∧
        ∀ j ∈ i, Behind (apply (restrict f i) j) δ := by
    obtain ⟨a, _, b, _, p, _, he, hr⟩ := hfs i hi
    obtain ⟨rfl, ht⟩ := ZFSet.pair_inj.mp (he.symm.trans (hgs i hi))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht
    exact hr
  refine ⟨x, hx, y, hy, g, hgN, ⟨hxf, hyf, fun i hi ↦ (props i hi).2.2.2.1, ?_⟩, hgf,
    fun i hi ↦ ⟨(props i hi).1, (props i hi).2.1, (props i hi).2.2.1⟩⟩
  intro i hi j hj hij
  obtain ⟨δ, hδ, hlt, hb⟩ := (props j hj).2.2.2.2
  refine ⟨δ, hδ, hb i hij _ (apply_mem_codomain hyf hi) _
    (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hxf hi, apply_mem_codomain hgf hi⟩) ?_, hlt⟩
  rw [apply_restrict (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi) hij]
  exact hgs i hi


/-- Finite cliques in the graph joining two indices if their left or their right
coordinates are related by B. -/
@[expose] public noncomputable def pairCliques (N : Set ZFSet.{u}) [TransitiveModel N]
    (W B x y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ i ∈ p, ∀ j ∈ p, i ≠ j →
    ZFSet.pair (apply x i) (apply x j) ∈ B ∨ ZFSet.pair (apply y i) (apply y j) ∈ B)
    (finSubsetsIn N W)

/-- The conclusion needed from the finite product argument in a CH model. -/
@[expose] public def PairProperty (N : Set ZFSet.{u}) [TransitiveModel N]
    (W S : ZFSet.{u}) : Prop :=
  ∃ C ∈ N, (∀ γ ∈ W, ∃ δ ∈ C, γ ∈ δ ∧ δ ∈ W) ∧
    ∀ B ∈ S, ∀ x ∈ N, ∀ y ∈ N, SeparatedPairs W C x y → Tagged N W S (pairCliques N W B x y)

/-- The pair property suffices for the replacement step. This includes taking two
fresh tags at each stage, building the order below a stem and pulling it back to ω₁. -/
public theorem PairProperty.canReplace (h : PairProperty N (aleph1In N) S)
    (hS : S ∈ N) (hg : ∀ B ∈ S, GoodIn N (aleph1In N) B)
    (hir : ∀ B ∈ S, ∀ α ∈ aleph1In N, ZFSet.pair α α ∉ B) :
    CanReplace N (aleph1In N) S := by
  intro D hD hs ha hn
  obtain ⟨B, hB, F, hF, hf⟩ := dangerous_of_failure hD ha hn
  obtain ⟨C, hC, hu, htag⟩ := h
  obtain ⟨x, hx, y, hy, g, hgN, hxy, hgf, hgs⟩ := hf.sequence hF hD hs ha (hg B hB) hC hu
  have hW := aleph1In_mem (M := N)
  have hBN := trans hS hB
  let P := pairCliques N (aleph1In N) B x y
  have hP : P ∈ N := sep_mem_of_definable (by zfdef) (finSubsetsIn_mem hW)
  refine (htag B hB x hx y hy hxy).replacement hP hD hB (hir B hB) ZFSet.sep_subset
    (ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn hW, fun i hi ↦
      (ZFSet.notMem_empty _ hi).elim⟩) hgN ?_ ?_
  · intro γ hγ
    have hγP : {γ} ∈ P := ZFSet.mem_sep.mpr ⟨singleton_mem_finSubsetsIn hW hγ,
      fun i hi j hj hne ↦ (hne ((ZFSet.mem_singleton.mp hi).trans
        (ZFSet.mem_singleton.mp hj).symm)).elim⟩
    exact ⟨_, hγP, _, apply_mem_codomain hgf hγ, (hgs γ hγ).1, γ,
      ZFSet.mem_singleton.mpr rfl, pair_apply_mem_of_isFunc hgf hγ⟩
  intro p hp i hi j hj a ha b hb hia hjb hne
  obtain ⟨hp, hc⟩ := ZFSet.mem_sep.mp hp
  have hiW := subset_of_mem_finSubsetsIn hW hp hi
  have hjW := subset_of_mem_finSubsetsIn hW hp hj
  have hu := isFunction_of_isFunc hgf
  obtain rfl := apply_eq_of_mem hu hia
  obtain rfl := apply_eq_of_mem hu hjb
  rcases hc i hi j hj (fun e ↦ hne (congrArg (apply g) e)) with h | h
  · exact hf.free _ (apply_mem_codomain hxy.left hiW) _ ha _ (apply_mem_codomain hxy.left hjW)
      _ hb (hgs i hiW).2.1 (hgs j hjW).2.1 h
  exact hf.free _ (apply_mem_codomain hxy.right hiW) _ ha _ (apply_mem_codomain hxy.right hjW)
    _ hb (hgs i hiW).2.2 (hgs j hjW).2.2 h

end Blocker

section Tuples

open Forcing.CaptureVertices
variable [TransitiveModel N] {V C L : ZFSet.{u}}

/-- A countable collection of open graphs with a common countable base X.
The pair (α,u) in V means that vertex α belongs to basic open u. -/
public structure OpenFamily (N : Set ZFSet.{u}) (S X V : ZFSet.{u}) : Prop where
  mem : S ∈ N
  small : IsCountableIn N S
  base : X ∈ N
  countable : IsCountableIn N X
  rel : V ∈ N
  rect : ∀ B ∈ S, ∀ a b, ZFSet.pair a b ∈ B →
    ∃ i ∈ X, ∃ j ∈ X, ZFSet.pair a i ∈ V ∧ ZFSet.pair b j ∈ V ∧
      ∀ c d, ZFSet.pair c i ∈ V → ZFSet.pair d j ∈ V → ZFSet.pair c d ∈ B

private noncomputable abbrev boxes (N : Set ZFSet.{u}) [TransitiveModel N] (X : ZFSet.{u}) :=
  finSubsetsIn N (ZFSet.prod ZFSet.omega X)

private def Fits (X V U d : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ i ∈ X, ZFSet.pair k i ∈ U → ZFSet.pair (apply d k) i ∈ V

private def Bad (X V D B U k a : ZFSet.{u}) : Prop :=
  (∀ i ∈ X, ZFSet.pair a i ∈ V → ∃ d ∈ D, Fits X V U d ∧ ZFSet.pair (apply d k) i ∈ V) ∧
    ¬ ∃ d ∈ D, Fits X V U d ∧ ZFSet.pair (apply d k) a ∈ B

private theorem OpenFamily.bound (h : OpenFamily N S X V)
    (hg : ∀ B ∈ S, GoodIn N (aleph1In N) B) (hD : D ∈ N) (hB : B ∈ S)
    {U k : ZFSet.{u}} (hU : U ∈ N) (hk : k ∈ N) :
    ∃ β ∈ aleph1In N, ∀ a ∈ aleph1In N, Bad X V D B U k a → a ∈ β := by
  have hW := aleph1In_mem (M := N)
  have hBN := trans h.mem hB
  have hX := h.base
  have hV := h.rel
  have hA : ZFSet.sep (Bad X V D B U k) (aleph1In N) ∈ N :=
    sep_mem_of_definable (by unfold Bad Fits; zfdef) hW
  by_contra hn
  obtain ⟨a, ha, b, hb, he⟩ := hg B hB _ hA ZFSet.sep_subset fun ξ hξ ↦ by
    by_contra hno
    refine hn ⟨_, succ_mem_aleph1 hξ, fun a ha hbad ↦ ?_⟩
    rcases lt_trichotomy_aleph1 ha hξ with h | rfl | h
    exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _,
      (hno ⟨a, ZFSet.mem_sep.mpr ⟨ha, hbad⟩, h⟩).elim]
  obtain ⟨i, hi, j, _, hai, hbj, hr⟩ := h.rect B hB a b he
  obtain ⟨d, hd, hf, hdi⟩ := (ZFSet.mem_sep.mp ha).2.1 i hi hai
  exact (ZFSet.mem_sep.mp hb).2.2 ⟨d, hd, hf, hr _ _ hdi hbj⟩

private def StepOK (X V L ξ a k B U β : ZFSet.{u}) : Prop :=
  (∀ b ∈ aleph1In N, Bad X V (apply L ξ) B U k b → b ∈ β) ∧
    ∃ η ∈ β, ∀ d ∈ N, d ∈ apply L η ↔ d ∈ apply L ξ ∧ ZFSet.pair (apply d k) a ∈ B

private theorem OpenFamily.exists_closed (h : OpenFamily N S X V)
    (hg : ∀ B ∈ S, GoodIn N (aleph1In N) B) (hCH : CHIn N) :
    ∃ C ∈ N, IsClubIn N C ∧ ∃ L ∈ N,
      (∀ D ∈ cntSubsetsIn N (finSeqs (aleph1In N)), ∃ ξ ∈ aleph1In N, apply L ξ = D) ∧
      (∀ ξ ∈ aleph1In N, apply L ξ ∈ N) ∧
      ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ ξ ∈ δ, ∀ a ∈ δ, ∀ k ∈ ZFSet.omega.{u}, ∀ B ∈ S,
        ∀ U ∈ boxes N X, StepOK (N := N) X V L ξ a k B U δ := by
  have hW := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hS := h.mem
  have hX := h.base
  have hV := h.rel
  have hU := finSubsetsIn_mem (prod_mem hw hX)
  have hU' : boxes N X ∈ N := hU
  have hUc := isCountableIn_finSubsetsIn (prod_mem hw hX)
    (isCountableIn_prod hw hX isCountableIn_omega h.countable)
  obtain ⟨L, hL, hLf, hLs⟩ := oca_ch_enum_cntFinSeqs hCH hW (hasInjectionIn_of_subset hW subset_rfl)
  let Q (γ : ZFSet.{u}) := ZFSet.prod (ZFSet.prod γ γ)
    (ZFSet.prod ZFSet.omega (ZFSet.prod S (boxes N X)))
  let Test (q β : ZFSet.{u}) := ∃ ξ ∈ aleph1In N, ∃ a ∈ aleph1In N, ∃ k ∈ ZFSet.omega.{u},
    ∃ B ∈ S, ∃ U ∈ boxes N X,
      q = ZFSet.pair (ZFSet.pair ξ a) (ZFSet.pair k (ZFSet.pair B U)) ∧
      StepOK (N := N) X V L ξ a k B U β
  have hT : Definable2 N Test := by
    unfold Test StepOK Bad Fits
    zfdef
  let Bound (γ β : ZFSet.{u}) := ∀ q ∈ Q γ, ∃ ζ ∈ β, Test q ζ
  have hBd : Definable2 N Bound := by unfold Bound Q; zfdef [hT]
  obtain ⟨C, hC, hc, hcl⟩ := exists_club_closed hBd fun γ hγ ↦ by
    have hγN := trans hW hγ
    have hγc := isCountableIn_of_mem_aleph1In hγ
    have hQ : Q γ ∈ N := prod_mem (prod_mem hγN hγN) (prod_mem hw (prod_mem hS hU))
    have hQc : IsCountableIn N (Q γ) := isCountableIn_prod (prod_mem hγN hγN)
      (prod_mem hw (prod_mem hS hU)) (isCountableIn_prod hγN hγN hγc hγc)
      (isCountableIn_prod hw (prod_mem hS hU) isCountableIn_omega
        (isCountableIn_prod hS hU h.small hUc))
    refine exists_countable_bound hQ hQc hT fun q hq ↦ ?_
    obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
    obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨k, hk, w, hw', rfl⟩ := ZFSet.mem_prod.mp hv
    obtain ⟨B, hB, U, hbox, rfl⟩ := ZFSet.mem_prod.mp hw'
    have hξW := mem_aleph1_trans hξ hγ
    have haW := mem_aleph1_trans ha hγ
    have hBN := trans hS hB
    have haN := trans hW haW
    have hkN := trans hw hk
    have hF := finSeqs_mem_of_mem hW
    obtain ⟨hD, hs, hd⟩ := (mem_cntSubsetsIn hF).mp (apply_mem_codomain hLf hξW)
    obtain ⟨β, hβ, hb⟩ := h.bound hg hD hB (trans hU hbox) hkN
    let D := ZFSet.sep (fun d ↦ ZFSet.pair (apply d k) a ∈ B) (apply L ξ)
    have hDN : D ∈ N := sep_mem_of_definable (by zfdef) hD
    obtain ⟨η, hη, he⟩ := hLs D ((mem_cntSubsetsIn hF).mpr ⟨hDN, ZFSet.sep_subset.trans hs,
      isCountableIn_of_subset hDN hD ZFSet.sep_subset hd⟩)
    obtain ⟨ζ, hζ, h1, h2⟩ : ∃ ζ ∈ aleph1In N, β ⊆ ζ ∧ η ∈ ζ := by
      rcases (isOrdinal_aleph1In.mem hβ).subset_total (isOrdinal_aleph1In.mem (succ_mem_aleph1 hη))
        with hh | hh
      · exact ⟨_, succ_mem_aleph1 hη, hh, ZFSet.mem_insert _ _⟩
      exact ⟨β, hβ, subset_rfl, hh (ZFSet.mem_insert _ _)⟩
    exact ⟨ζ, hζ, ξ, hξW, a, haW, k, hk, B, hB, U, hbox, rfl,
      fun b hbW hbad ↦ h1 (hb b hbW hbad), η, h2, fun d _ ↦ by rw [he]; exact ZFSet.mem_sep⟩
  refine ⟨C, hC, hc, L, hL, hLs, fun ξ hξ ↦ apply_mem hL (trans hW hξ), fun δ hδ ↦
    ⟨(hcl δ hδ).1, ?_⟩⟩
  intro ξ hξ a ha k hk B hB U hu
  have ho := isOrdinal_aleph1In.mem (hc.1 hδ)
  obtain ⟨m, hm, hξm, ham⟩ : ∃ m ∈ δ, ξ ⊆ m ∧ a ⊆ m := by
    rcases (ho.mem hξ).subset_total (ho.mem ha) with hs | hs
    exacts [⟨a, ha, hs, subset_rfl⟩, ⟨ξ, hξ, subset_rfl, hs⟩]
  obtain ⟨γ, hγ, hmg, _⟩ := (hcl δ hδ).2 m hm
  obtain ⟨β, hβ, _, ζ, hζ, hb⟩ := (hcl δ hδ).2 γ hγ
  obtain ⟨η, hη, ξ', _, a', _, k', _, B', _, U', _, he, h⟩ := hb _
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ho.mem hξ).mem_of_subset_of_mem (ho.mem hγ) hξm hmg,
        (ho.mem ha).mem_of_subset_of_mem (ho.mem hγ) ham hmg⟩,
      ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hB, hu⟩⟩⟩)
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
  have hs := ho.isTransitive _ (ho.isTransitive _ (ho.isTransitive _ hβ hζ) hη)
  obtain ⟨η', hη', he'⟩ := h.2
  exact ⟨fun b hb hh ↦ hs (h.1 b hb hh), η', hs hη', he'⟩

private def Near (N : Set ZFSet.{u}) [TransitiveModel N] (X V D z : ZFSet.{u}) :=
  ∀ U ∈ boxes N X, Fits X V U z → ∃ d ∈ D, Fits X V U d

private def Apart (C a b : ZFSet.{u}) := ∃ δ ∈ C, a ∈ δ ∧ δ ∈ b

private theorem edges {ι : Type*} [Finite ι] (h : OpenFamily N S X V) (hc : IsClubIn N C)
    (hl : ∀ ξ ∈ aleph1In N, apply L ξ ∈ N)
    (hcl : ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ ξ ∈ δ, ∀ a ∈ δ, ∀ k ∈ ZFSet.omega.{u}, ∀ B ∈ S,
      ∀ U ∈ boxes N X, StepOK (N := N) X V L ξ a k B U δ)
    {ξ z : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hz : Near N X V (apply L ξ) z)
    (t b : ι → ZFSet.{u}) (ht : ∀ i, t i ∈ ZFSet.omega) (hb : ∀ i, b i ∈ S)
    (hm : ∀ i, apply z (t i) ∈ aleph1In N) (hhigh : ∀ i, Apart C ξ (apply z (t i)))
    (hd : ∀ i j, i ≠ j → Apart C (apply z (t i)) (apply z (t j)) ∨
      Apart C (apply z (t j)) (apply z (t i))) :
    ∀ U ∈ boxes N X, Fits X V U z → ∃ d ∈ apply L ξ, Fits X V U d ∧
      ∀ i, ZFSet.pair (apply d (t i)) (apply z (t i)) ∈ b i := by
  classical
  let _ := Fintype.ofFinite ι
  let x (i : ι) := apply z (t i)
  have hsep (i j : ι) (hne : i ≠ j) (hle : (x i).rank ≤ (x j).rank) :
      Apart C (x i) (x j) := by
    refine (hd i j hne).resolve_right ?_
    rintro ⟨δ, _, h1, h2⟩
    exact hle.not_gt ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2))
  have main (s : Finset ι) : ∀ δ ∈ C, ξ ∈ δ → (∀ i ∈ s, x i ∈ δ) →
      ∃ η ∈ δ, Near N X V (apply L η) z ∧ ∀ d ∈ apply L η, d ∈ apply L ξ ∧
        ∀ i ∈ s, ZFSet.pair (apply d (t i)) (x i) ∈ b i := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
    intro δ hδ hξδ hall
    rcases s.eq_empty_or_nonempty with rfl | hs
    · exact ⟨ξ, hξδ, hz, fun _ hd ↦ ⟨hd, by simp⟩⟩
    obtain ⟨i, hi, hmax⟩ := s.exists_max_image (fun i ↦ (x i).rank) hs
    obtain ⟨γ, hγ, hξγ, hγi, hprev⟩ :
        ∃ γ ∈ C, ξ ∈ γ ∧ γ ∈ x i ∧ ∀ j ∈ s.erase i, x j ∈ γ := by
      rcases (s.erase i).eq_empty_or_nonempty with he | hn
      · obtain ⟨γ, hγ, hξγ, hγi⟩ := hhigh i
        exact ⟨γ, hγ, hξγ, hγi, by simp [he]⟩
      obtain ⟨j, hj, hmj⟩ := (s.erase i).exists_max_image (fun i ↦ (x i).rank) hn
      obtain ⟨hne, hjs⟩ := Finset.mem_erase.mp hj
      obtain ⟨γ, hγ, hjγ, hγi⟩ := hsep j i hne (hmax j hjs)
      obtain ⟨θ, _, hξθ, hθj⟩ := hhigh j
      refine ⟨γ, hγ, mem_aleph1In_trans (hc.1 hγ) (mem_aleph1In_trans (hm j) hξθ hθj)
        hjγ, hγi, fun k hk ↦ ?_⟩
      by_cases he : k = j
      · exact he ▸ hjγ
      obtain ⟨θ, _, h1, h2⟩ := hsep k j he (hmj k hk)
      exact mem_aleph1In_trans (hc.1 hγ) (mem_aleph1In_trans (hm j) h1 h2) hjγ
    obtain ⟨η, hηγ, hnear, hhit⟩ := ih _ (Finset.erase_ssubset hi) γ hγ hξγ hprev
    have hηδ := mem_aleph1In_trans (hc.1 hδ) (mem_aleph1In_trans (hm i) hηγ hγi) (hall i hi)
    have hx := prod_mem (omega_mem (M := N)) h.base
    obtain ⟨ν, hν, hνm⟩ := ((hcl δ hδ).2 η hηδ (x i) (hall i hi) _ (ht i) _ (hb i) _
      (empty_mem_finSubsetsIn hx)).2
    refine ⟨ν, hν, fun U hU hzU ↦ ?_, fun d hd ↦ ?_⟩
    · have he : ∃ d ∈ apply L η, Fits X V U d ∧ ZFSet.pair (apply d (t i)) (x i) ∈ b i := by
        by_contra hn
        have hbad : Bad X V (apply L η) (b i) U (t i) (x i) := by
          refine ⟨fun j hj hij ↦ ?_, hn⟩
          have hp := ZFSet.pair_mem_prod.mpr ⟨ht i, hj⟩
          obtain ⟨d, hd, hf⟩ := hnear _ (insert_mem_finSubsetsIn hx hp hU)
            fun k hk w hw hkw ↦ by
              rcases ZFSet.mem_insert_iff.mp hkw with he | he
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                exact hij
              exact hzU k hk w hw he
          exact ⟨d, hd, fun k hk w hw hkw ↦ hf k hk w hw (ZFSet.mem_insert_of_mem _ hkw),
            hf _ (ht i) j hj (ZFSet.mem_insert _ _)⟩
        exact ZFSet.mem_asymm hγi (((hcl γ hγ).2 η hηγ ∅ (hcl γ hγ).1 _ (ht i) _ (hb i) U hU).1
          _ (hm i) hbad)
      obtain ⟨d, hd, hf, he⟩ := he
      exact ⟨d, (hνm d (trans (hl η (mem_aleph1_trans hηγ (hc.1 hγ))) hd)).mpr ⟨hd, he⟩, hf⟩
    obtain ⟨hd', he⟩ := (hνm d (trans (hl ν (mem_aleph1_trans hν (hc.1 hδ))) hd)).mp hd
    refine ⟨(hhit d hd').1, fun j hj ↦ ?_⟩
    by_cases hji : j = i
    · exact hji ▸ he
    exact (hhit d hd').2 j (Finset.mem_erase.mpr ⟨hji, hj⟩)
  obtain ⟨δ, hδ, hξδ, hall⟩ : ∃ δ ∈ C, ξ ∈ δ ∧ ∀ i ∈ Finset.univ, x i ∈ δ := by
    rcases isEmpty_or_nonempty ι with hi | hi
    · obtain ⟨δ, hδ, hξδ⟩ := hc.2.1 ξ hξ
      exact ⟨δ, hδ, hξδ, fun i ↦ isEmptyElim i⟩
    obtain ⟨i, _, hmax⟩ := Finset.univ.exists_max_image (fun i ↦ (x i).rank) Finset.univ_nonempty
    obtain ⟨δ, hδ, hiδ⟩ := hc.2.1 _ (hm i)
    obtain ⟨θ, _, h1, h2⟩ := hhigh i
    refine ⟨δ, hδ, mem_aleph1In_trans (hc.1 hδ) (mem_aleph1In_trans (hm i) h1 h2) hiδ,
      fun j hj ↦ ?_⟩
    by_cases he : j = i
    · exact he ▸ hiδ
    obtain ⟨θ, _, h1, h2⟩ := hsep j i he (hmax j hj)
    exact mem_aleph1In_trans (hc.1 hδ) (mem_aleph1In_trans (hm i) h1 h2) hiδ
  obtain ⟨η, _, hnear, hh⟩ := main _ δ hδ hξδ hall
  intro U hU hu
  obtain ⟨d, hd, hf⟩ := hnear U hU hu
  exact ⟨d, (hh d hd).1, hf, fun i ↦ (hh d hd).2 i (Finset.mem_univ _)⟩


private theorem sample (h : OpenFamily N S X V) {A : ZFSet.{u}} (hA : A ∈ N)
    (hs : A ⊆ finSeqs (aleph1In N)) (ha : ∃ a, a ∈ A) :
    ∃ D ∈ cntSubsetsIn N (finSeqs (aleph1In N)), D ⊆ A ∧ ∀ a ∈ A, Near N X V D a := by
  obtain ⟨a, ha⟩ := ha
  have hV := h.rel
  have hX := h.base
  have hw := omega_mem (M := N)
  have hU : boxes N X ∈ N := finSubsetsIn_mem (prod_mem hw hX)
  have hUc := isCountableIn_finSubsetsIn (prod_mem hw hX)
    (isCountableIn_prod hw hX isCountableIn_omega h.countable)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hU hA
    (P := fun U d ↦ (∃ z ∈ A, Fits X V U z) → Fits X V U d) (by unfold Fits; zfdef)
    fun U _ ↦ by
      by_cases h : ∃ z ∈ A, Fits X V U z
      · exact ⟨_, h.choose_spec.1, fun _ ↦ h.choose_spec.2⟩
      exact ⟨a, ha, fun hy ↦ (h hy).elim⟩
  have hr : ran f ⊆ A := fun d hd ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hd
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  exact ⟨_, (mem_cntSubsetsIn (finSeqs_mem_of_mem aleph1In_mem)).mpr ⟨ran_mem hf, hr.trans hs,
    isCountableIn_of_hasInjectionIn (ran_mem hf) hU (hasInjectionIn_ran_of_func hU hf hff) hUc⟩,
    hr, fun a ha U hu hf ↦ ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hu⟩,
      hfs U hu ⟨a, ha, hf⟩⟩⟩

private theorem thinPetals {A p : ZFSet.{u}} (hA : A ∈ N) (hu : ¬ IsCountableIn N A)
    (hp : p ∈ N) (hpf : ZFSet.IsFunc A (finSubsetsIn N (aleph1In N)) p) :
    ∃ Y ∈ N, Y ⊆ A ∧ ¬ IsCountableIn N Y ∧ ∃ r ∈ N,
      (∀ a ∈ Y, ∀ b ∈ Y, a ≠ b → apply p a ∩ apply p b = r) ∧
        ∃ m : ℕ, ∃ f ∈ N, ∀ a ∈ Y, IsBijection (zfNat m) (apply p a \ r) (apply f a) := by
  have hW := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hF := finSeqs_mem_of_mem hW
  obtain ⟨Y, hY, hs, hy, r, hr, _, _, hd⟩ := exists_uncountable_delta_subset
    hA hW hp hu hpf
  let E (a n e : ZFSet.{u}) := IsBijection n (apply p a \ r) e
  have he : Definable3 N E := by
    unfold E IsBijection IsInjection IsSurjection
    zfdef
    all_goals exact LabelCovers.term_sdiff (.apply (.const hp) (.var _)) (.const hr)
  let Size (a n : ZFSet.{u}) := ∃ e ∈ finSeqs (aleph1In N), E a n e
  have hsize : Definable2 N Size := by unfold Size; zfdef [he]
  obtain ⟨n, hn, hnu⟩ := exists_uncountable_class hY hw isCountableIn_omega hy hsize
    fun a ha ↦ by
      have hpa := apply_mem_codomain hpf (hs ha)
      have hpar := mem_finSubsetsIn_of_subset hW hpa (G := apply p a \ r)
        fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
      obtain ⟨_, hs', m, e, _, he'⟩ := (mem_finSubsetsIn hW).mp hpar
      exact ⟨_, zfNat_mem_omega m, e, mem_finSeqs.mpr ⟨_, zfNat_mem_omega m,
        codomain he'.1.1 (fun i hi ↦ hs' (apply_mem_codomain he'.1.1 hi))⟩, he'⟩
  have hnN := trans hw hn
  have hZ : ZFSet.sep (fun a ↦ Size a n) Y ∈ N := sep_mem_of_definable (by zfdef [hsize]) hY
  obtain ⟨f, hf, _, hfs⟩ := exists_selector_of_definable hZ hF (P := fun a e ↦ E a n e)
    (by zfdef [he]) fun a ha ↦ (ZFSet.mem_sep.mp ha).2
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨_, hZ, ZFSet.sep_subset.trans hs, hnu, r, hr, fun a ha b hb ↦
    hd a (ZFSet.mem_sep.mp ha).1 b (ZFSet.mem_sep.mp hb).1, m, f, hf, hfs⟩

private theorem pairedSample (h : OpenFamily N S X V)
    {Y p r f x y : ZFSet.{u}} {m : ℕ} (hY : Y ∈ N) (hYs : Y ⊆ aleph1In N)
    (hu : ¬ IsCountableIn N Y) (hf : f ∈ N)
    (hps : ∀ a ∈ Y, apply p a ⊆ aleph1In N)
    (hfs : ∀ a ∈ Y, IsBijection (zfNat m) (apply p a \ r) (apply f a))
    (hx : x ∈ N) (hy : y ∈ N) (hxy : SeparatedPairs (aleph1In N) C x y) :
    ∃ (k : ZFSet.{u}) (_ : k ∈ ZFSet.omega) (l r' : Fin m → ZFSet.{u}),
      (∀ i, l i ∈ ZFSet.omega) ∧ (∀ i, r' i ∈ ZFSet.omega) ∧ ∃ z ∈ N,
      (∀ a ∈ Y, apply z a ∈ finSeqs (aleph1In N) ∧ apply (apply z a) k = a ∧
        ∀ i : Fin m,
          apply (apply z a) (l i) = apply x (apply (apply f a) (zfNat i.val)) ∧
          apply (apply z a) (r' i) = apply y (apply (apply f a) (zfNat i.val))) ∧
      ∃ D ∈ cntSubsetsIn N (finSeqs (aleph1In N)), D ⊆ ran z ∧ ∀ a ∈ Y,
        Near N X V D (apply z a) ∧ (∀ d ∈ ran z, ∃ a ∈ Y, apply z a = d) := by
  classical
  let J := Option (Fin m × Bool)
  let e := Fintype.equivFin J
  let k := zfNat.{u} (e none).val
  let l (i : Fin m) := zfNat.{u} (e (some (i, false))).val
  let r' (i : Fin m) := zfNat.{u} (e (some (i, true))).val
  let L := zfFinSeq m l
  let R := zfFinSeq m r'
  have hW := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hk : k ∈ N := trans hw (zfNat_mem_omega _)
  have hL : L ∈ N := tuple_mem fun i ↦ trans hw (zfNat_mem_omega _)
  have hR : R ∈ N := tuple_mem fun i ↦ trans hw (zfNat_mem_omega _)
  have hm := trans hw (zfNat_mem_omega m)
  have hF := finSeqs_mem_of_mem hW
  let Read (a d : ZFSet.{u}) := apply d k = a ∧ ∀ i ∈ zfNat.{u} m,
    apply d (apply L i) = apply x (apply (apply f a) i) ∧
    apply d (apply R i) = apply y (apply (apply f a) i)
  have hd : Definable2 N Read := by unfold Read; zfdef
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable hY hF hd fun a ha ↦ by
    let w : J → ZFSet.{u} := fun
      | none => a
      | some (i, false) => apply x (apply (apply f a) (zfNat i.val))
      | some (i, true) => apply y (apply (apply f a) (zfNat i.val))
    have hw' (j : J) : w j ∈ aleph1In N := by
      have hi (i : Fin m) := hps a ha (ZFSet.mem_sdiff.mp
        (apply_mem_codomain (hfs a ha).1.1 (index_mem i))).1
      rcases j with _ | ⟨i, _ | _⟩
      exacts [hYs ha, apply_mem_codomain hxy.left (hi i), apply_mem_codomain hxy.right (hi i)]
    let d := zfFinSeq _ (w ∘ e.symm)
    have hh (j : J) : apply d (zfNat (e j).val) = w j := by simp [d]
    refine ⟨d, mem_finSeqs.mpr ⟨_, zfNat_mem_omega _, tuple_func fun i ↦ hw' (e.symm i)⟩,
      hh none, fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    change apply d (apply (zfFinSeq m l) _) = _ ∧ apply d (apply (zfFinSeq m r') _) = _
    simp [l, r', d, w]
  have hrange (d) (hd : d ∈ ran z) : ∃ a ∈ Y, apply z a = d := by
    obtain ⟨a, ha⟩ := mem_ran.mp hd
    exact ⟨a, (ZFSet.pair_mem_prod.mp (hzf.1 ha)).1, apply_eq_of_mem (isFunction_of_isFunc hzf) ha⟩
  obtain ⟨a, ha⟩ := (ZFSet.eq_empty_or_nonempty Y).resolve_left
    (fun he ↦ hu (he ▸ isCountableIn_empty))
  obtain ⟨D, hD, hs, hd⟩ := sample h (ran_mem hz) (fun d hd ↦ by
    obtain ⟨a, ha, rfl⟩ := hrange d hd
    exact apply_mem_codomain hzf ha) ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hzf ha⟩⟩
  refine ⟨k, zfNat_mem_omega _, l, r', fun _ ↦ zfNat_mem_omega _, fun _ ↦ zfNat_mem_omega _, z, hz,
    fun a ha ↦ ⟨apply_mem_codomain hzf ha, (hzs a ha).1, fun i ↦ ?_⟩, D, hD, hs, fun a ha ↦
      ⟨hd _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hzf ha⟩), hrange⟩⟩
  simpa only [L, R, tuple_apply] using (hzs a ha).2 _ (index_mem i)

private theorem crossBox (h : OpenFamily N S X V) {m : ℕ} {z : ZFSet.{u}}
    {l r : Fin m → ZFSet.{u}} (hl : ∀ i, l i ∈ ZFSet.omega) (hr : ∀ i, r i ∈ ZFSet.omega)
    (hB : B ∈ S) (he : ∀ i j, i ≠ j →
      ZFSet.pair (apply z (l i)) (apply z (l j)) ∈ B ∨
      ZFSet.pair (apply z (r i)) (apply z (r j)) ∈ B) :
    ∃ U ∈ boxes N X, Fits X V U z ∧ ∀ d, Fits X V U d → ∀ i j, i ≠ j →
      ZFSet.pair (apply d (l i)) (apply z (l j)) ∈ B ∨
      ZFSet.pair (apply d (r i)) (apply z (r j)) ∈ B := by
  classical
  have main (s : Finset (Fin m × Fin m)) :
      ∃ U ∈ boxes N X, Fits X V U z ∧ ∀ d, Fits X V U d → ∀ i j, (i, j) ∈ s → i ≠ j →
        ZFSet.pair (apply d (l i)) (apply z (l j)) ∈ B ∨
        ZFSet.pair (apply d (r i)) (apply z (r j)) ∈ B := by
    have hP := prod_mem (omega_mem (M := N)) h.base
    induction s using Finset.induction_on with
    | empty =>
      exact ⟨_, empty_mem_finSubsetsIn hP, fun _ _ _ _ hp ↦ (ZFSet.notMem_empty _ hp).elim,
        fun _ _ _ _ hp ↦ (Finset.notMem_empty _ hp).elim⟩
    | @insert p s _ ih =>
      obtain ⟨i, j⟩ := p
      obtain ⟨U, hu, hf, hh⟩ := ih
      by_cases hn : i = j
      · refine ⟨U, hu, hf, fun d hd i' j' hij hne ↦ ?_⟩
        rcases Finset.mem_insert.mp hij with h' | h'
        · cases h'
          exact (hne hn).elim
        exact hh d hd i' j' h' hne
      obtain ⟨k, hk, a, ha, hz, ht⟩ :
          ∃ k ∈ ZFSet.omega.{u}, ∃ a ∈ X, ZFSet.pair (apply z k) a ∈ V ∧
            ∀ d, ZFSet.pair (apply d k) a ∈ V →
              ZFSet.pair (apply d (l i)) (apply z (l j)) ∈ B ∨
              ZFSet.pair (apply d (r i)) (apply z (r j)) ∈ B := by
        rcases he i j hn with he | he
        · obtain ⟨a, ha, _, _, hz, h', hh⟩ := h.rect B hB _ _ he
          exact ⟨_, hl i, a, ha, hz, fun _ hd ↦ .inl (hh _ _ hd h')⟩
        obtain ⟨a, ha, _, _, hz, h', hh⟩ := h.rect B hB _ _ he
        exact ⟨_, hr i, a, ha, hz, fun _ hd ↦ .inr (hh _ _ hd h')⟩
      refine ⟨_, insert_mem_finSubsetsIn hP (ZFSet.pair_mem_prod.mpr ⟨hk, ha⟩) hu,
        fun k' hk' a' ha' h' ↦ ?_, fun d hd i' j' hij hne ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp h' with he | he
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hz
        exact hf k' hk' a' ha' he
      rcases Finset.mem_insert.mp hij with h' | h'
      · cases h'
        exact ht d (hd k hk a ha (ZFSet.mem_insert _ _))
      exact hh d (fun k hk a ha h ↦ hd k hk a ha (ZFSet.mem_insert_of_mem _ h)) i' j' h' hne
  obtain ⟨U, hu, hf, hh⟩ := main Finset.univ
  exact ⟨U, hu, hf, fun d hd i j ↦ hh d hd i j (Finset.mem_univ _)⟩

private theorem SeparatedPairs.below {x y : ZFSet.{u}}
    (h : SeparatedPairs (aleph1In N) C x y) {j : ZFSet.{u}} (hj : j ∈ aleph1In N) :
    j ⊆ apply x j ∧ apply x j ∈ apply y j := by
  have hw (i) (hi : i ∈ aleph1In N) : apply x i ∈ apply y i := by
    obtain ⟨_, _, h1, h2⟩ := h.within i hi
    exact mem_aleph1In_trans (apply_mem_codomain h.right hi) h1 h2
  refine ⟨?_, hw j hj⟩
  induction j using ZFSet.inductionOn with
  | h j ih =>
    intro i hi
    have hiW := mem_aleph1_trans hi hj
    obtain ⟨_, _, h1, h2⟩ := h.across i hiW j hj hi
    have hx := apply_mem_codomain h.left hj
    exact (isOrdinal_aleph1In.mem hiW).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hx)
      (ih i hi hiW)
      (mem_aleph1In_trans hx (hw i hiW) (mem_aleph1In_trans hx h1 h2))

private theorem SeparatedPairs.select {x y C' : ZFSet.{u}} (hc : IsClubIn N C)
    (hc' : C' ⊆ C) (hl : ∀ δ ∈ C', ∀ a ∈ δ, ∃ β ∈ C, a ∈ β ∧ β ∈ δ)
    (h : SeparatedPairs (aleph1In N) C' x y)
    {α i : ZFSet.{u}} (hα : α ∈ aleph1In N) (hi : i ∈ aleph1In N) :
    ∃ v, (v = x ∨ v = y) ∧ (Apart C α (apply v i) ∨ Apart C (apply v i) α) := by
  obtain ⟨δ, hδ, h1, h2⟩ := h.within i hi
  obtain ⟨β, hβ, h3, h4⟩ := hl δ hδ _ h1
  rcases lt_trichotomy_aleph1 hα (hc.1 (hc' hδ)) with h | h | h
  · exact ⟨y, .inr rfl, .inl ⟨δ, hc' hδ, h, h2⟩⟩
  · exact ⟨x, .inl rfl, .inr ⟨β, hβ, h3, h.symm ▸ h4⟩⟩
  exact ⟨x, .inl rfl, .inr ⟨β, hβ, h3, mem_aleph1In_trans hα h4 h⟩⟩

private theorem SeparatedPairs.space {x y C' : ZFSet.{u}}
    (h : SeparatedPairs (aleph1In N) C' x y) (hc' : C' ⊆ C)
    {i j v w : ZFSet.{u}} (hi : i ∈ aleph1In N) (hj : j ∈ aleph1In N) (hij : i ∈ j)
    (hv : v = x ∨ v = y) (hw : w = x ∨ w = y) : Apart C (apply v i) (apply w j) := by
  obtain ⟨δ, hδ, h1, h2⟩ := h.across i hi j hj hij
  refine ⟨δ, hc' hδ, ?_, ?_⟩
  · rcases hv with rfl | rfl
    · exact mem_aleph1In_trans (mem_aleph1_trans h2 (apply_mem_codomain h.left hj))
        (h.below hi).2 h1
    exact h1
  rcases hw with rfl | rfl
  · exact h2
  exact mem_aleph1In_trans (apply_mem_codomain h.right hj) h2 (h.below hj).2

private theorem matching {m : ℕ} (h : OpenFamily N S X V) (hc : IsClubIn N C)
    (hl : ∀ ξ ∈ aleph1In N, apply L ξ ∈ N)
    (hcl : ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ ξ ∈ δ, ∀ a ∈ δ, ∀ k ∈ ZFSet.omega.{u}, ∀ B ∈ S,
      ∀ U ∈ boxes N X, StepOK (N := N) X V L ξ a k B U δ)
    {C' ξ z k x y B' : ZFSet.{u}} (hc' : C' ⊆ C)
    (hlim : ∀ δ ∈ C', ∀ a ∈ δ, ∃ β ∈ C, a ∈ β ∧ β ∈ δ)
    (hxy : SeparatedPairs (aleph1In N) C' x y)
    (hξ : ξ ∈ aleph1In N) (hz : Near N X V (apply L ξ) z)
    (hk : k ∈ ZFSet.omega) (ha : apply z k ∈ aleph1In N) (ha' : Apart C ξ (apply z k))
    {l r f : Fin m → ZFSet.{u}} (hleft : ∀ i, l i ∈ ZFSet.omega) (hr : ∀ i, r i ∈ ZFSet.omega)
    (hf : ∀ i, f i ∈ aleph1In N) (hfi : Function.Injective f) (hhi : ∀ i, Apart C ξ (f i))
    (he : ∀ i, apply z (l i) = apply x (f i) ∧ apply z (r i) = apply y (f i))
    (hB : B ∈ S) (hB' : B' ∈ S)
    (hne : ∀ i j, i ≠ j → ZFSet.pair (apply z (l i)) (apply z (l j)) ∈ B ∨
      ZFSet.pair (apply z (r i)) (apply z (r j)) ∈ B) :
    ∃ d ∈ apply L ξ, ZFSet.pair (apply d k) (apply z k) ∈ B' ∧ ∀ i j,
      ZFSet.pair (apply d (l i)) (apply z (l j)) ∈ B ∨
      ZFSet.pair (apply d (r i)) (apply z (r j)) ∈ B := by
  obtain ⟨U, hU, hu, hu'⟩ := crossBox h hleft hr hB hne
  have aux (i) : ∃ t v, (t = l i ∧ v = x ∨ t = r i ∧ v = y) ∧
      (Apart C (apply z k) (apply v (f i)) ∨ Apart C (apply v (f i)) (apply z k)) := by
    obtain ⟨v, hv, hs⟩ := hxy.select hc hc' hlim ha (hf i)
    rcases hv with rfl | rfl
    exacts [⟨l i, v, .inl ⟨rfl, rfl⟩, hs⟩, ⟨r i, v, .inr ⟨rfl, rfl⟩, hs⟩]
  choose t v ht using aux
  have hv (i) : v i = x ∨ v i = y := (ht i).1.imp And.right And.right
  have hw (i) : t i ∈ ZFSet.omega := by
    rcases (ht i).1 with h | h
    exacts [h.1.symm ▸ hleft i, h.1.symm ▸ hr i]
  have het (i) : apply z (t i) = apply (v i) (f i) := by
    rcases (ht i).1 with h | h
    · rw [h.1, h.2, (he i).1]
    rw [h.1, h.2, (he i).2]
  let T : Option (Fin m) → ZFSet.{u} := fun | none => k | some i => t i
  let G : Option (Fin m) → ZFSet.{u} := fun | none => B' | some _ => B
  have hT : ∀ i, T i ∈ ZFSet.omega := by rintro (_ | i); exacts [hk, hw i]
  have hG : ∀ i, G i ∈ S := by rintro (_ | i); exacts [hB', hB]
  have hm : ∀ i, apply z (T i) ∈ aleph1In N := by
    rintro (_ | i)
    · exact ha
    change apply z (t i) ∈ _
    rw [het]
    rcases hv i with hv | hv
    · rw [hv]; exact apply_mem_codomain hxy.left (hf i)
    rw [hv]; exact apply_mem_codomain hxy.right (hf i)
  have hhigh : ∀ i, Apart C ξ (apply z (T i)) := by
    rintro (_ | i)
    · exact ha'
    change Apart C ξ (apply z (t i))
    rw [het]
    obtain ⟨δ, hδ, h1, h2⟩ := hhi i
    obtain ⟨hs, hxy'⟩ := hxy.below (hf i)
    refine ⟨δ, hδ, h1, ?_⟩
    rcases hv i with hv | hv
    · rw [hv]; exact hs h2
    rw [hv]; exact mem_aleph1In_trans (apply_mem_codomain hxy.right (hf i)) (hs h2) hxy'
  have hd : ∀ i j, i ≠ j → Apart C (apply z (T i)) (apply z (T j)) ∨
      Apart C (apply z (T j)) (apply z (T i)) := by
    rintro (_ | i) (_ | j) hne
    · exact (hne rfl).elim
    · simpa only [T, het] using (ht j).2
    · simpa only [T, het] using (ht i).2.symm
    simp only [T, het]
    rcases lt_trichotomy_aleph1 (hf i) (hf j) with h | h | h
    · exact .inl (hxy.space hc' (hf i) (hf j) h (hv i) (hv j))
    · exact (hne (congrArg some (hfi h))).elim
    exact .inr (hxy.space hc' (hf j) (hf i) h (hv j) (hv i))
  obtain ⟨d, hd, hdU, hmatch⟩ := edges h hc hl hcl hξ hz T G hT hG hm hhigh hd U hU hu
  refine ⟨d, hd, hmatch none, fun i j ↦ ?_⟩
  by_cases hij : i = j
  · subst j
    have hh : ZFSet.pair (apply d (t i)) (apply z (t i)) ∈ B := hmatch (some i)
    rcases (ht i).1 with h | h
    · exact .inl (by rwa [h.1] at hh)
    exact .inr (by rwa [h.1] at hh)
  exact hu' d hdU i j hij


/-- The finite clique argument inside a transitive model of CH. The club used for
separating pairs is chosen before the destructive preorder or its tags are known. -/
public theorem OpenFamily.pairProperty (h : OpenFamily N S X V)
    (hg : ∀ B ∈ S, GoodIn N (aleph1In N) B) (hCH : CHIn N)
    (hsym : ∀ B ∈ S, ∀ a b, ZFSet.pair a b ∈ B → ZFSet.pair b a ∈ B) :
    PairProperty N (aleph1In N) S := by
  obtain ⟨C, hC, hc, L, _, hLs, hl, hcl⟩ := h.exists_closed hg hCH
  obtain ⟨hlim, hlim'⟩ := isClubIn_limitPoints hC hc.1
    ((unbounded_aleph1_iff_not_isCountableIn hC hc.1).mp hc.2.1)
  let C' := C ∩ ZFSet.sep (fun δ ↦ IsLimitOrdinal δ ∧ ∀ a ∈ δ, ∃ b ∈ C, a ∈ b ∧ b ∈ δ)
    (aleph1In N)
  have hc' : IsClubIn N C' := isClubIn_inter hC hlim hc hlim'
  have hs : C' ⊆ C := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hlim'' (δ) (hδ : δ ∈ C') := (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hδ).2).2.2
  refine ⟨C', inter_mem hC hlim, fun γ hγ ↦ ?_, ?_⟩
  · obtain ⟨δ, hδ, h⟩ := hc'.2.1 γ hγ
    exact ⟨δ, hδ, h, hc'.1 hδ⟩
  intro B hB x hx y hy hxy B' hB' F hF hu
  let W := aleph1In N
  have hW := aleph1In_mem (M := N)
  let P := pairCliques N W B x y
  have hBN := trans h.mem hB
  have hP : P ∈ N := sep_mem_of_definable (by zfdef) (finSubsetsIn_mem hW)
  let A := ZFSet.sep (fun a ↦ ∃ p ∈ P, ZFSet.pair a p ∈ F) W
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hW
  have hAu : ¬ IsCountableIn N A := (unbounded_aleph1_iff_not_isCountableIn hA
    ZFSet.sep_subset).mp fun γ hγ ↦ by
      obtain ⟨a, ha, hlt, hp⟩ := hu γ hγ
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hp⟩, hlt⟩
  obtain ⟨p, hp, hpf, hps⟩ := exists_selector_of_definable hA hP
    (P := fun a p ↦ ZFSet.pair a p ∈ F) (by zfdef) fun a ha ↦ (ZFSet.mem_sep.mp ha).2
  have hpf' := codomain (C := finSubsetsIn N W) hpf
    (fun a ha ↦ (ZFSet.mem_sep.mp (apply_mem_codomain hpf ha)).1)
  obtain ⟨Y, hY, hYs, hYu, r, hr, hroot, m, f, hf, hfs⟩ := thinPetals hA hAu hp hpf'
  have hw : Y ⊆ W := hYs.trans ZFSet.sep_subset
  have hpsub (a) (ha : a ∈ Y) := subset_of_mem_finSubsetsIn hW
    (apply_mem_codomain hpf' (hYs ha))
  obtain ⟨k, hk, l, t, hleft, hright, z, _, hzs, D, hD, hDs, hd⟩ :=
    pairedSample h hY hw hYu hf hpsub hfs hx hy hxy
  obtain ⟨ξ, hξ, hξD⟩ := hLs D hD
  obtain ⟨γ, hγ, hξγ⟩ := hc.2.1 ξ hξ
  have hγW := hc.1 hγ
  obtain ⟨hZ, huZ⟩ := not_isCountableIn_sep_above (E := fun a ↦ apply p a) hY hr hγW hYu
    (by zfdef) (fun _ ha ↦ apply_mem hp ha) hpsub (fun a ha b hb hn ↦
      (hroot a ha b hb hn).symm ▸ subset_rfl)
  obtain ⟨a, haZ, hγa⟩ := unbounded_of_uncountable_aleph1 hZ
    (ZFSet.sep_subset.trans hw) huZ γ hγW
  obtain ⟨ha, hah⟩ := ZFSet.mem_sep.mp haZ
  have haW := hw ha
  have hpa := apply_mem_codomain hpf (hYs ha)
  let e (a : ZFSet.{u}) (i : Fin m) := apply (apply f a) (zfNat i.val)
  have he {a} (ha : a ∈ Y) (i) : e a i ∈ apply p a ∧ e a i ∉ r :=
    ZFSet.mem_sdiff.mp (apply_mem_codomain (hfs a ha).1.1 (index_mem i))
  have hei : Function.Injective (e a) := fun i j heq ↦ Fin.ext (zfNat_injective
    ((hfs a ha).1.apply_inj (index_mem i) (index_mem j) heq))
  have hen {a} (ha : a ∈ Y) {i} (hi : i ∈ apply p a) (hin : i ∉ r) : ∃ j, e a j = i := by
    obtain ⟨j, hj, h⟩ := (hfs a ha).2.2 i (ZFSet.mem_sdiff.mpr ⟨hi, hin⟩)
    obtain ⟨j, rfl⟩ := index_cases hj
    exact ⟨j, apply_eq_of_mem (isFunction_of_isFunc (hfs a ha).1.1) h⟩
  obtain ⟨_, hka, heta⟩ := hzs a ha
  have hnear : Near N X V (apply L ξ) (apply z a) := hξD.symm ▸ (hd a ha).1
  obtain ⟨d, hD', htag, hcross⟩ := matching h hc hl hcl hs hlim'' hxy hξ hnear hk
    (hka.symm ▸ haW) (hka.symm ▸ (show Apart C ξ a from ⟨γ, hγ, hξγ, hγa⟩))
    hleft hright (f := e a) (fun i ↦ hpsub a ha (he ha i).1) hei
    (fun i ↦ ⟨γ, hγ, hξγ, hah _ (he ha i).1 (he ha i).2⟩) heta hB hB'
    (fun i j hne ↦ by
      rw [(heta i).1, (heta j).1, (heta i).2, (heta j).2]
      exact (ZFSet.mem_sep.mp hpa).2 _ (he ha i).1 _ (he ha j).1 (fun h ↦ hne (hei h)))
  rw [hξD] at hD'
  obtain ⟨b, hb, rfl⟩ := (hd a ha).2 d (hDs hD')
  obtain ⟨_, hkb, hetb⟩ := hzs b hb
  rw [hkb, hka] at htag
  have hpb := apply_mem_codomain hpf (hYs hb)
  refine ⟨b, hw hb, _, hpb, a, haW, _, hpa, hps b (hYs hb), hps a (hYs ha), htag,
    ZFSet.mem_sep.mpr ⟨union_mem_finSubsetsIn hW (apply_mem_codomain hpf' (hYs hb))
      (apply_mem_codomain hpf' (hYs ha)), ?_⟩⟩
  let Adj (i j : ZFSet.{u}) := ZFSet.pair (apply x i) (apply x j) ∈ B ∨
    ZFSet.pair (apply y i) (apply y j) ∈ B
  have hba (i) (hi : i ∈ apply p b) (j) (hj : j ∈ apply p a) (hne : i ≠ j) : Adj i j := by
    by_cases heq : b = a
    · rw [heq] at hi
      exact (ZFSet.mem_sep.mp hpa).2 i hi j hj hne
    by_cases hir : i ∈ r
    · exact (ZFSet.mem_sep.mp hpa).2 i (ZFSet.mem_inter.mp (show i ∈ apply p b ∩ apply p a
        by rwa [hroot b hb a ha heq])).2 j hj hne
    by_cases hjr : j ∈ r
    · exact (ZFSet.mem_sep.mp hpb).2 i hi j (ZFSet.mem_inter.mp (show j ∈ apply p b ∩ apply p a
        by rwa [hroot b hb a ha heq])).1 hne
    obtain ⟨u, rfl⟩ := hen hb hi hir
    obtain ⟨v, rfl⟩ := hen ha hj hjr
    have hh := hcross u v
    rw [(hetb u).1, (heta v).1, (hetb u).2, (heta v).2] at hh
    exact hh
  intro i hi j hj hne
  rcases ZFSet.mem_union.mp hi with hi | hi <;> rcases ZFSet.mem_union.mp hj with hj | hj
  · exact (ZFSet.mem_sep.mp hpb).2 i hi j hj hne
  · exact hba i hi j hj hne
  · exact (hba j hj i hi hne.symm).imp (hsym B hB _ _) (hsym B hB _ _)
  exact (ZFSet.mem_sep.mp hpa).2 i hi j hj hne

end Tuples

section Start

variable [TransitiveModel N] {V : ZFSet.{u}}

private theorem OpenFamily.code (h : OpenFamily N S X V) (hw : W ∈ N) (hb : B ∈ S) :
    ∃ E ∈ N, ∃ T ∈ N, Code W B X E T := by
  have hx := h.base
  have hv := h.rel
  have hB := trans h.mem hb
  let T := ZFSet.pairSep (fun a s ↦ ∀ i ∈ X, i ∈ s ↔ ZFSet.pair a i ∈ V) W (powersetIn N X)
  let E := ZFSet.sep (fun e ↦ ∃ i ∈ X, ∃ j ∈ X, i ∈ e ∧ j ∈ e ∧
    ∀ a ∈ W, ∀ b ∈ W, ZFSet.pair a i ∈ V → ZFSet.pair b j ∈ V → ZFSet.pair a b ∈ B)
    (powersetIn N X)
  have hE : E ∈ N := sep_mem_of_definable (by zfdef) (powersetIn_mem hx)
  have hT : T ∈ N := pairSep_mem (by zfdef) hw (powersetIn_mem hx)
  refine ⟨E, hE, T, hT, ?_, ?_, ?_⟩
  · intro α _ β _ he a ha b hb'
    obtain ⟨i, hi, j, hj, hai, hbj, hr⟩ := h.rect B hb α β he
    refine ⟨{i, j}, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hx).mpr
      ⟨insert_mem (trans hx hi) (singleton_mem (trans hx hj)), ?_⟩,
      i, hi, j, hj, by simp, by simp, fun c _ d _ ↦ hr c d⟩, ?_⟩
    · intro k hk
      simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hk
      rcases hk with rfl | rfl <;> assumption
    intro k hk
    simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hk
    rcases hk with rfl | rfl
    · exact ZFSet.mem_union.mpr (.inl (((pair_mem_pairSep.mp ha).2.2 _ hi).mpr hai))
    exact ZFSet.mem_union.mpr (.inr (((pair_mem_pairSep.mp hb').2.2 _ hj).mpr hbj))
  · intro α hα
    have := trans hw hα
    let a := ZFSet.sep (fun i ↦ ZFSet.pair α i ∈ V) X
    have ha : a ∈ N := sep_mem_of_definable (by zfdef) hx
    refine ⟨a, pair_mem_pairSep.mpr ⟨hα, (mem_powersetIn hx).mpr ⟨ha, ZFSet.sep_subset⟩,
      fun i hi ↦ by simp [a, hi]⟩, ?_⟩
    intro b hb'
    obtain ⟨_, hbx, hr⟩ := pair_mem_pairSep.mp hb'
    ext i
    exact ⟨fun hi ↦ by
      have hix := ((mem_powersetIn hx).mp hbx).2 hi
      exact ZFSet.mem_sep.mpr ⟨hix, (hr i hix).mp hi⟩,
      fun hi ↦ (hr i (ZFSet.mem_sep.mp hi).1).mpr (ZFSet.mem_sep.mp hi).2⟩
  intro e he
  obtain ⟨_, i, hi, j, hj, hie, hje, hr⟩ := ZFSet.mem_sep.mp he
  exact ⟨i, hie, hi, j, hje, hj, fun α hα β hβ a ha b hb' ha' hb'' ↦ hr α hα β hβ
    (((pair_mem_pairSep.mp ha).2.2 i hi).mp ha') (((pair_mem_pairSep.mp hb').2.2 j hj).mp hb'')⟩

/-- Under GCH one may force MA and continuum ℵ₂ while keeping all the given graphs good. -/
public theorem OpenFamily.force {M : CTM.{u}} (h : OpenFamily M.carrier S X V)
    (hGCH : GCHIn M.carrier) (hg : ∀ B ∈ S, GoodIn M.carrier (aleph1In M.carrier) B)
    (hsym : ∀ B ∈ S, ∀ a b, ZFSet.pair a b ∈ B → ZFSet.pair b a ∈ B)
    (hir : ∀ B ∈ S, ∀ α ∈ aleph1In M.carrier, ZFSet.pair α α ∉ B) :
    ∃ N : CTM.{u}, M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ∀ B ∈ S, GoodIn N.carrier (aleph1In N.carrier) B := by
  refine iteration M hGCH h.mem (fun _ hb ↦ ⟨X, h.base, h.countable, h.code aleph1In_mem hb⟩)
    hg ?_
  intro K hs h1 hCH hg'
  obtain ⟨f, hf, hfi⟩ := h.small
  obtain ⟨g, hgm, hgi⟩ := h.countable
  have h' : OpenFamily K.carrier S X V := ⟨hs h.mem, ⟨f, hs hf, hfi⟩, hs h.base,
    ⟨g, hs hgm, hgi⟩, hs h.rel, h.rect⟩
  rw [← h1] at hg' hir ⊢
  exact (h'.pairProperty hg' hCH hsym).canReplace h'.mem hg' hir

private abbrev NatPairing (c : ZFSet.{u}) :=
  IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega c

/-- The first differing coordinate of the two binary rows has the form c(n,m). -/
@[expose] public def Color (c n x y : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) k ∈ c ∧
    (∀ j ∈ k, apply x j = ∅ ↔ apply y j = ∅) ∧ ¬ (apply x k = ∅ ↔ apply y k = ∅)

/-- A binary array whose first differences realize every color on every unbounded set. -/
@[expose] public def HypothesisIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ c ∈ N, IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega c ∧
    ∃ f ∈ N, ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ N, A ⊆ aleph1In N →
      (∀ ξ ∈ aleph1In N, ∃ α ∈ A, ξ ∈ α) →
      ∃ α ∈ A, ∃ β ∈ A, Color c n (apply f α) (apply f β)

open Forcing.FormulaMeta in
private theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HypothesisIn M) :=
  HasSentence.of_uniform (by unfold HypothesisIn Color; uform_auto)

private theorem large_coord {c n : ZFSet.{u}} (hc : NatPairing c) (hn : n ∈ ZFSet.omega)
    (l : ℕ) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ k : ℕ, l ≤ k ∧ ZFSet.pair (ZFSet.pair n m) (zfNat k) ∈ c := by
  have h (m : ℕ) := ZFSet.pair_mem_prod.mpr (And.intro hn (zfNat_mem_omega m))
  choose v hv using fun m ↦ mem_omega_iff.mp (apply_mem_codomain hc.1 (h m))
  have hi : Function.Injective v := by
    intro a b hab
    have he := hc.apply_inj (h a) (h b) (by rw [hv a, hv b, hab])
    exact zfNat_injective (ZFSet.pair_injective he).2
  obtain ⟨_, ⟨m, rfl⟩, hlt⟩ := (Set.infinite_range_of_injective hi).exists_gt l
  exact ⟨_, zfNat_mem_omega m, _, hlt.le, hv m ▸ pair_apply_mem_of_isFunc hc.1 (h m)⟩

private theorem tree_small {f A c n : ZFSet.{u}} (hc : NatPairing c) (hn : n ∈ ZFSet.omega)
    (hf : ∀ a ∈ A, ZFSet.IsFunc ZFSet.omega (zfNat 2) (apply f a))
    (hno : ¬ ∃ a ∈ A, ∃ b ∈ A, Color c n (apply f a) (apply f b)) :
    IsNowhereDenseTree (ZFSet.sep (fun s ↦ ∃ a ∈ A, s ⊆ apply f a) rndBinSeqs) := by
  refine ⟨ZFSet.sep_subset, ?_⟩
  intro s hs
  obtain ⟨l, hl, hs'⟩ := mem_finSeqs.mp hs
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨m, hm, k, hk, hmk⟩ := large_coord hc hn l
  obtain ⟨t, ht, hst, hkt, _⟩ := extend_const_mem_rndBinSeqs hs zero_mem_two k
  let r := restrict t (zfNat k)
  have hr : r ∈ rndBinSeqs := restrict_mem_rndBinSeqs ht (zfNat_mem_omega k) hkt
  have hd : dom r = zfNat k := dom_restrict_of_subset hkt
  have hsr : s ⊆ r := by
    intro p hp
    obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hs'.1 hp)
    exact pair_mem_restrict.mpr ⟨hst hp, zfNat_subset_of_le hk ha⟩
  by_contra h
  push Not at h
  have h0 := h _ (extend_mem_rndBinSeqs hr zero_mem_two)
    (fun _ hp ↦ ZFSet.mem_insert_iff.mpr (.inr (hsr hp)))
  have h1 := h _ (extend_mem_rndBinSeqs hr (zfNat_mem_iff.mpr (show 1 < 2 by decide)))
    (fun _ hp ↦ ZFSet.mem_insert_iff.mpr (.inr (hsr hp)))
  obtain ⟨_, a, ha, hra⟩ := ZFSet.mem_sep.mp h0
  obtain ⟨_, b, hb, hrb⟩ := ZFSet.mem_sep.mp h1
  refine hno ⟨a, ha, b, hb, m, hm, _, zfNat_mem_omega k, hmk, ?_, ?_⟩
  · intro j hj
    obtain ⟨d, hrd⟩ := mem_dom.mp (show j ∈ dom r by rw [hd]; exact hj)
    rw [apply_eq_of_mem (isFunction_of_isFunc (hf a ha))
        (hra (ZFSet.mem_insert_iff.mpr (.inr hrd))),
      apply_eq_of_mem (isFunction_of_isFunc (hf b hb)) (hrb (ZFSet.mem_insert_iff.mpr (.inr hrd)))]
  rw [← hd, apply_eq_of_mem (isFunction_of_isFunc (hf a ha)) (hra (ZFSet.mem_insert _ _)),
    apply_eq_of_mem (isFunction_of_isFunc (hf b hb)) (hrb (ZFSet.mem_insert _ _))]
  exact fun h ↦ Nat.one_ne_zero (zfNat_injective (a₁ := 1) (a₂ := 0) (h.mp rfl))


private theorem coloring_graphs {f c : ZFSet.{u}} (hf : f ∈ N) (hc : c ∈ N) (hw : W ∈ N) :
    ∃ S ∈ N, IsCountableIn N S ∧
      (∀ B ∈ S, ∃ n ∈ ZFSet.omega.{u}, ∀ a b, ZFSet.pair a b ∈ B ↔
        a ∈ W ∧ b ∈ W ∧ Color c n (apply f a) (apply f b)) ∧
      (∀ n ∈ ZFSet.omega.{u}, ∃ B ∈ S, ∀ a b, ZFSet.pair a b ∈ B ↔
        a ∈ W ∧ b ∈ W ∧ Color c n (apply f a) (apply f b)) := by
  have hw' : ZFSet.omega.{u} ∈ N := omega_mem
  have h0 := empty_mem N
  let P := fun n (B : ZFSet.{u}) ↦ ∀ a ∈ W, ∀ b ∈ W,
    ZFSet.pair a b ∈ B ↔ Color c n (apply f a) (apply f b)
  have hpow := powersetIn_mem (prod_mem hw hw)
  have ht (n) (hn : n ∈ ZFSet.omega.{u}) : ∃ B ∈ powersetIn N (ZFSet.prod W W), P n B := by
    have := trans hw' hn
    let B := ZFSet.pairSep (fun a b ↦ Color c n (apply f a) (apply f b)) W W
    have hB : B ∈ N := pairSep_mem (by unfold Color; zfdef) hw hw
    refine ⟨B, (mem_powersetIn (prod_mem hw hw)).mpr ⟨hB, ?_⟩, ?_⟩
    · intro p hp
      obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    intro a ha b hb
    exact ⟨fun h ↦ (pair_mem_pairSep.mp h).2.2, fun h ↦ pair_mem_pairSep.mpr ⟨ha, hb, h⟩⟩
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hw' hpow (P := P)
    (by unfold P Color; zfdef) ht
  have hall (n) (hn : n ∈ ZFSet.omega.{u}) (a b) : ZFSet.pair a b ∈ apply g n ↔
      a ∈ W ∧ b ∈ W ∧ Color c n (apply f a) (apply f b) := by
    constructor
    · intro h
      obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (((mem_powersetIn (prod_mem hw hw)).mp
        (apply_mem_codomain hgf hn)).2 h)
      exact ⟨ha, hb, (he n hn a ha b hb).mp h⟩
    rintro ⟨ha, hb, h⟩
    exact (he n hn a ha b hb).mpr h
  refine ⟨ran g, ran_mem hg, hasInjectionIn_ran_of_func hw' hg hgf, ?_, fun n hn ↦
    ⟨_, apply_mem_ran_of_isFunc hgf hn, hall n hn⟩⟩
  intro B hb
  obtain ⟨n, hn, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hgf)).mp hb
  rw [dom_eq_of_isFunc hgf] at hn
  exact ⟨n, hn, hall n hn⟩

private theorem color_rect {c n a b : ZFSet.{u}}
    (ha : ZFSet.IsFunc ZFSet.omega (zfNat 2) a) (hb : ZFSet.IsFunc ZFSet.omega (zfNat 2) b)
    (h : Color c n a b) :
    ∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ a ∧ t ⊆ b ∧
      ∀ x y, ZFSet.IsFunc ZFSet.omega (zfNat 2) x → ZFSet.IsFunc ZFSet.omega (zfNat 2) y →
        s ⊆ x → t ⊆ y → Color c n x y := by
  obtain ⟨m, hm, k, hk, hmk, he, hd⟩ := h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor ha (k + 1),
    _, restrict_mem_rndBinSeqs_of_cantor hb (k + 1), ZFSet.sep_subset, ZFSet.sep_subset, ?_⟩
  have eq {u v j : ZFSet.{u}} (hu : ZFSet.IsFunc ZFSet.omega (zfNat 2) u)
      (hv : ZFSet.IsFunc ZFSet.omega (zfNat 2) v)
      (h : restrict u (zfNat (k + 1)) ⊆ v) (hj : j ∈ zfNat (k + 1)) :
      apply v j = apply u j :=
    apply_eq_of_mem (isFunction_of_isFunc hv) (h (pair_mem_restrict.mpr
      ⟨pair_apply_mem_of_isFunc hu (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj), hj⟩))
  intro x y hx hy hs ht
  refine ⟨m, hm, _, hk, hmk, ?_, ?_⟩
  · intro j hj
    have hj' := zfNat_subset_of_le (Nat.le_succ k) hj
    rw [eq ha hx hs hj', eq hb hy ht hj']
    exact he j hj
  have hj : zfNat.{u} k ∈ zfNat (k+1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
  rw [eq ha hx hs hj, eq hb hy ht hj]
  exact hd


private theorem exists_color_model :
    ∃ K : CTM.{0}, MartinAxiomAleph1In K.carrier ∧ ContinuumEqAleph2In K.carrier ∧
      HypothesisIn K.carrier := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{0}
  obtain ⟨L, hL, hu, hs, hthin⟩ := chIn_implies_existsLuzinSetIn (gchIn_implies_chIn hGCH)
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hL hu
  obtain ⟨c, hc, hci⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  have hf' (a) (ha : a ∈ aleph1In M.carrier) :=
    (mem_cantorRealsIn.mp (hs (apply_mem_codomain hfi.1 ha))).2
  obtain ⟨S, hS, hSc, hB, hn⟩ := coloring_graphs hf hc hW
  have hX := rndBinSeqs_mem (M := M.carrier)
  let V := ZFSet.pairSep (fun a s ↦ s ⊆ apply f a) (aleph1In M.carrier) rndBinSeqs
  have hV : V ∈ M.carrier := pairSep_mem (by zfdef) hW hX
  have hopen : OpenFamily M.carrier S rndBinSeqs V := by
    refine ⟨hS, hSc, hX, isCountableIn_rndBinSeqs, hV, ?_⟩
    intro B hb a b hab
    obtain ⟨n, _, he⟩ := hB B hb
    obtain ⟨ha, hb, h⟩ := (he a b).mp hab
    obtain ⟨s, hs, t, ht, hsa, htb, hst⟩ := color_rect (hf' a ha) (hf' b hb) h
    refine ⟨s, hs, t, ht, pair_mem_pairSep.mpr ⟨ha, hs, hsa⟩,
      pair_mem_pairSep.mpr ⟨hb, ht, htb⟩, ?_⟩
    intro x y hx hy
    obtain ⟨hx, _, hsx⟩ := pair_mem_pairSep.mp hx
    obtain ⟨hy, _, hty⟩ := pair_mem_pairSep.mp hy
    exact (he x y).mpr ⟨hx, hy, hst _ _ (hf' x hx) (hf' y hy) hsx hty⟩
  have hg (B) (hb : B ∈ S) : GoodIn M.carrier (aleph1In M.carrier) B := by
    obtain ⟨n, hn, he⟩ := hB B hb
    intro A hA hAs hu
    by_contra hno
    let T := ZFSet.sep (fun s ↦ ∃ a ∈ A, s ⊆ apply f a) rndBinSeqs
    have hT : T ∈ M.carrier := sep_mem_of_definable (by zfdef) hX
    have ht : IsNowhereDenseTree T := by
      refine tree_small hci hn (fun a ha ↦ hf' a (hAs ha)) ?_
      rintro ⟨a, ha, b, hb, h⟩
      exact hno ⟨a, ha, b, hb, (he a b).mpr ⟨hAs ha, hAs hb, h⟩⟩
    have hbody := sep_inTreeBody_mem hL hT
    refine (unbounded_aleph1_iff_not_isCountableIn hA hAs).mp hu
      (isCountableIn_of_hasInjectionIn hA hbody ?_ (hthin T hT ht))
    refine hasInjectionIn_of_selector hA hbody (P := fun a y ↦ apply f a = y)
      (by zfdef) ?_ ?_
    · intro a ha
      exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hfi.1 (hAs ha),
        fun s hs hsa ↦ ZFSet.mem_sep.mpr ⟨hs, a, ha, hsa⟩⟩, rfl⟩
    exact fun _ ha _ hb _ _ ha' hb' ↦ hfi.apply_inj (hAs ha) (hAs hb) (ha'.trans hb'.symm)
  have hsym (B) (hb : B ∈ S) (a b) (hab : ZFSet.pair a b ∈ B) : ZFSet.pair b a ∈ B := by
    obtain ⟨n, _, he⟩ := hB B hb
    obtain ⟨ha, hb, m, hm, k, hk, hmk, h, h'⟩ := (he a b).mp hab
    exact (he b a).mpr ⟨hb, ha, m, hm, k, hk, hmk, fun j hj ↦ (h j hj).symm,
      fun h ↦ h' h.symm⟩
  have hir (B) (hb : B ∈ S) (a) (_ : a ∈ aleph1In M.carrier) : ZFSet.pair a a ∉ B := by
    intro h
    obtain ⟨n, _, he⟩ := hB B hb
    obtain ⟨_, _, _, _, _, _, _, _, h⟩ := (he a a).mp h
    exact h Iff.rfl
  obtain ⟨K, hk, h1, hma, h2, hg'⟩ := hopen.force hGCH hg hsym hir
  refine ⟨K, hma, h2, c, hk hc, hci, f, hk hf, ?_⟩
  intro n hn' A hA hAs hu
  obtain ⟨B, hb, he⟩ := hn n hn'
  obtain ⟨a, ha, b, hb, hab⟩ := hg' B hb A hA hAs hu
  exact ⟨a, ha, b, hb, ((he a b).mp hab).2.2⟩

open Cardinal

/-- The Solovay–Tennenbaum conclusion and the preserved first-difference array in one model. -/
public noncomputable def forcing :
    ConsistentWithZFC ((SetTheory.MartinsAxiomKappa (aleph 1) ∧ continuum.{0} = aleph 2) ∧
      HypothesisIn (Set.univ : Set ZFSet.{0})) := by
  apply Classical.choice
  obtain ⟨φ, hφ, he⟩ := exists_sentence
  obtain ⟨M, hma, h2, h⟩ := exists_color_model
  have hs := (he M.carrier).mpr h
  let hc : ConsistentWithZFC (HypothesisIn (Set.univ : Set ZFSet.{0})) :=
    ⟨φ, hφ, he _, M, hs⟩
  exact ⟨maContinuumEqAleph2ConsistentWithZFC.and hc ⟨M,
    ⟨satisfies_martinAxiomAleph1Sentence_iff.mpr hma,
      satisfies_continuumEqAleph2Sentence_iff.mpr h2⟩, hs⟩⟩

end Start

open Set Cardinal TopologicalSpace FilippovDiskConstructions
open Filter Topology PearlTopologyProceedings1
/-- An uncountable planar set in which each uncountable subset realizes
a direction in every nonempty open subset of the circle. -/
public def WeaklyLuzin (L : Set ℂ) : Prop :=
  ¬ L.Countable ∧ ∀ S ⊆ L, ¬ S.Countable →
    ∀ A : Set S1, IsOpen A → A.Nonempty →
    ∃ p ∈ S, ∃ q ∈ S, ∃ h : q ≠ p, unitDir p q h ∈ A

variable {L : Set ℂ}

private def pos (x : FilippovSet L) : ℂ := (proj x).val

private theorem cpos : Continuous (pos (L := L)) :=
  continuous_subtypeVal.comp continuous_proj

private def dir (p : L) (x : FilippovSet L) : S1 := x.val.2 p

private theorem cdir (p : L) : Continuous (dir p) :=
  (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)

private theorem ext_on (hin : L ⊆ Metric.ball (0 : ℂ) 1) {p : L} {x y : FilippovSet L}
    (hx : pos x = p.val) (hy : pos y = p.val) (hd : dir p x = dir p y) : x = y :=
  (eq_liftOn hin hx).trans ((congrArg (liftOn hin p) hd).trans (eq_liftOn hin hy).symm)

private def cut (K : Set (FilippovSet L)) : Set L :=
  {p | p.val ∈ pos '' K ∧ ∃ x ∉ K, pos x = p.val}

private theorem countable_cut (hw : WeaklyLuzin L) {K : Set (FilippovSet L)}
    (hk : IsClosed K) : (cut K).Countable := by
  obtain ⟨B, hb, _, hb'⟩ := exists_countable_basis ℂ
  obtain ⟨C, hc, _, hc'⟩ := exists_countable_basis S1
  let E (W : Set ℂ) (A : Set S1) : Set ℂ :=
    {p ∈ L | p ∈ W ∩ (pos '' K) ∧ A.Nonempty ∧
      ∀ q ∈ W ∩ (pos '' K), ∀ h : q ≠ p, unitDir p q h ∉ A}
  have small (W : Set ℂ) (A : Set S1) (ha : A ∈ C) : (E W A).Countable := by
    by_contra hn
    obtain ⟨p, hp⟩ := (show (E W A).Infinite from fun hf ↦ hn hf.countable).nonempty
    obtain ⟨s, hs, t, ht, he, hm⟩ :=
      hw.2 (E W A) (fun _ h ↦ h.1) hn A (hc'.isOpen ha) hp.2.2.1
    exact hs.2.2.2 t ht.2.1 he hm
  apply ((hb.biUnion fun W _ ↦ hc.biUnion (small W)).preimage Subtype.val_injective).mono
  rintro p ⟨hpk, x, hx, he⟩
  obtain ⟨A, r, ho, hd, hr, hsub⟩ :=
    (exists_basic_nbhd_subset hk.isOpen_compl hx).2 p he
  obtain ⟨W, hW, hpW, hWr⟩ := hb'.exists_subset_of_mem_open
    (Metric.mem_ball_self (x := p.val) hr) Metric.isOpen_ball
  obtain ⟨U, hU, hxU, hUA⟩ := hc'.exists_subset_of_mem_open hd ho
  refine mem_iUnion₂.mpr ⟨W, hW, mem_iUnion₂.mpr ⟨U, hU, p.property,
    ⟨hpW, hpk⟩, ⟨_, hxU⟩, ?_⟩⟩
  rintro _ ⟨hw', y, hy, rfl⟩ h hyU
  exact hsub (mem_sectorNbhd_of_mem_planeSector ⟨hWr hw', h, hUA hyU⟩) hy

private theorem normal (hin : L ⊆ Metric.ball (0 : ℂ) 1) (hw : WeaklyLuzin L) :
    PerfectlyNormalSpace (FilippovSet L) := by
  have : CompactSpace (FilippovSet L) := compactSpace_filippovSet L
  constructor
  intro K hk
  let f (p : L) (z : FilippovSet L) := (pos z, dir p z)
  have cf (p : L) : Continuous (f p) := cpos.prodMk (cdir p)
  have he : K = pos ⁻¹' (pos '' K) ∩ ⋂ p ∈ cut K, f p ⁻¹' (f p '' K) := by
    ext x
    refine ⟨fun hx ↦ ⟨mem_image_of_mem _ hx, mem_iInter₂.mpr
      fun _ _ ↦ mem_image_of_mem _ hx⟩, ?_⟩
    rintro ⟨hx, hfx⟩
    by_contra hn
    by_cases h : pos x ∈ L
    · let p : L := ⟨_, h⟩
      obtain ⟨y, hy, hxy⟩ := mem_iInter₂.mp hfx p ⟨hx, x, hn, rfl⟩
      have hyx : y = x := ext_on hin (p := p) (congrArg Prod.fst hxy) rfl (congrArg Prod.snd hxy)
      exact hn (hyx ▸ hy)
    obtain ⟨y, hy, hxy⟩ := hx
    have hyx : x = y := eq_of_proj_eq_of_notMem (Subtype.ext hxy.symm) h
    exact hn (hyx.symm ▸ hy)
  rw [he]
  exact ((hk.isCompact.image cpos).isClosed.isGδ.preimage cpos).inter
    (IsGδ.biInter (countable_cut hw hk) fun p _ ↦
      (hk.isCompact.image (cf p)).isClosed.isGδ.preimage (cf p))

private theorem range_pos (hin : L ⊆ Metric.ball (0 : ℂ) 1) :
    range (pos (L := L)) = Metric.closedBall 0 1 := by
  refine Subset.antisymm (range_subset_iff.mpr fun x ↦ (proj x).property) fun z hz ↦ ?_
  by_cases he : z ∈ L
  · exact ⟨liftOn hin ⟨z, he⟩ oneS1, rfl⟩
  exact ⟨liftOff ⟨z, hz⟩ he, rfl⟩

private theorem fibres (hin : L ⊆ Metric.ball (0 : ℂ) 1) :
    HasConnectedFibers (pos (L := L)) := by
  intro z
  by_cases h : z ∈ L
  · let p : L := ⟨z, h⟩
    have he : pos ⁻¹' {z} = range (liftOn hin p) := by
      ext x
      exact ⟨fun hx ↦ ⟨dir p x, (eq_liftOn hin (z := x) (p := p) hx).symm⟩, by rintro ⟨_, rfl⟩; rfl⟩
    have : PathConnectedSpace S1 := pathConnectedSpace_S1
    rw [he]
    exact isPreconnected_range (continuous_liftOn hin p)
  apply Set.Subsingleton.isPreconnected
  intro x (hx : pos x = z) y (hy : pos y = z)
  exact eq_of_proj_eq_of_notMem (Subtype.ext (hx.trans hy.symm)) (show pos x ∉ L from hx.symm ▸ h)

private noncomputable def polar (p : L) (x : FilippovSet L) : ℝ × S1 :=
  (dist (pos x) p.val, dir p x)

private theorem cpolar (p : L) : Continuous (polar p) :=
  (cpos.dist continuous_const).prodMk (cdir p)

private theorem polar_fibres (hin : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) :
    HasConnectedFibers (polar p) := by
  rintro ⟨t, u⟩
  let z := p.val + (t : ℂ) * u.val
  have unpack {x} (h : polar p x = (t, u)) : pos x = z := by
    have ht : dist (pos x) p.val = t := congrArg Prod.fst h
    have hu : dir p x = u := congrArg Prod.snd h
    unfold z
    rw [← ht, ← hu, dist_eq_norm, show (‖pos x - p.val‖ : ℂ) * (dir p x).val =
      pos x - p.val from x.property p, add_sub_cancel]
  by_cases h : z = p.val
  · apply Set.Subsingleton.isPreconnected
    intro x (hx : polar p x = (t, u)) y (hy : polar p y = (t, u))
    exact ext_on hin ((unpack hx).trans h) ((unpack hy).trans h)
      (congrArg Prod.snd (hx.trans hy.symm))
  by_cases hex : (polar p ⁻¹' {(t, u)}).Nonempty
  · obtain ⟨x, hx⟩ := hex
    have aux {y : FilippovSet L} (hy : pos y = z) : dir p y = unitDir p.val z h := by
      have hne : pos y ≠ p.val := hy.symm ▸ h
      exact (coord_eq_unitDir y p hne).trans (by
        apply Subtype.ext
        change (pos y - p.val) / (‖pos y - p.val‖ : ℂ) = _
        rw [hy]
        rfl)
    have he : polar p ⁻¹' {(t, u)} = pos ⁻¹' {z} := by
      ext y
      refine ⟨fun hy ↦ unpack hy, fun hy ↦ ?_⟩
      have hxy : pos y = pos x := (show pos y = z from hy).trans (unpack hx).symm
      exact (show polar p y = polar p x from Prod.ext
        (congrArg (fun a ↦ dist a p.val) hxy) ((aux hy).trans (aux (unpack hx)).symm)).trans
        (show polar p x = (t, u) from hx)
    rw [he]
    exact fibres hin z
  rw [not_nonempty_iff_eq_empty.mp hex]
  exact isPreconnected_empty

private theorem polar_range (hin : L ⊆ Metric.ball (0 : ℂ) 1) (p : L)
    {r : ℝ} (hr : r ≤ 1 - ‖p.val‖) (A : Set S1) :
    Ico 0 r ×ˢ A ⊆ range (polar p) := by
  rintro ⟨t, u⟩ ⟨⟨ht, ht'⟩, _⟩
  change 0 ≤ t at ht
  change t < r at ht'
  rcases ht.eq_or_lt with e | ht
  · subst t
    refine ⟨liftOn hin p u, Prod.ext (dist_self _) ?_⟩
    classical
    change (if _ : p = p then u else _) = u
    simp
  let z := p.val + (t : ℂ) * u.val
  have hd : dist z p.val = t := by
    simp only [z, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real,
      Real.norm_of_nonneg ht.le, norm_eq_of_mem_sphere, mul_one]
  have hm : z ∈ range (pos (L := L)) := by
    rw [range_pos hin, Metric.mem_closedBall]
    refine (dist_triangle z p.val 0).trans ?_
    rw [hd, dist_zero_right]
    exact le_sub_iff_add_le.mp (ht'.le.trans hr)
  obtain ⟨x, hx⟩ := hm
  obtain ⟨hne, he⟩ := unitDir_add_smul_pos p.val u ht
  refine ⟨x, Prod.ext ((congrArg (fun a ↦ dist a p.val) hx).trans hd) ?_⟩
  have h : pos x ≠ p.val := hx.symm ▸ hne
  refine (coord_eq_unitDir x p h).trans (Eq.trans ?_ he)
  apply Subtype.ext
  change (pos x - p.val) / (‖pos x - p.val‖ : ℂ) = _
  rw [hx]
  rfl

private theorem local_conn (hin : L ⊆ Metric.ball (0 : ℂ) 1) :
    LocallyConnectedSpace (FilippovSet L) := by
  have : CompactSpace (FilippovSet L) := compactSpace_filippovSet L
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x V hv
  obtain ⟨W, hwv, hw, hx⟩ := mem_nhds_iff.mp hv
  by_cases he : pos x ∈ L
  · let p : L := ⟨pos x, he⟩
    obtain ⟨A, r, ho, hd, hr, hsub⟩ :=
      (exists_basic_nbhd_subset hw hx).2 p rfl
    obtain ⟨U, hu, hxu, hua, huc⟩ := exists_open_pathConnected_arc ho hd
    let s := min r (1 - ‖p.val‖)
    have hs : 0 < s := lt_min hr (sub_pos.mpr (by
      simpa only [Metric.mem_ball, dist_zero_right] using hin he))
    refine ⟨_, ?_, isPreconnected_preimage_of_connectedFibers (cpolar p).isClosedMap
      (polar_fibres hin p) (isPreconnected_Ico.prod huc.isConnected.isPreconnected)
      (polar_range hin p (min_le_right r _) U), fun y hy ↦ ?_⟩
    · refine mem_of_superset ((isOpen_sectorNbhd p hu s).mem_nhds
        (show x ∈ sectorNbhd p U s from ⟨Metric.mem_ball_self hs, hxu⟩)) ?_
      exact fun _ hy ↦ ⟨⟨dist_nonneg, hy.1⟩, hy.2⟩
    exact hwv (hsub ⟨hy.1.2.trans_le (min_le_left _ _), hua hy.2⟩)
  obtain ⟨r, hr, hsub⟩ := (exists_basic_nbhd_subset hw hx).1 he
  have hc : IsPreconnected (Metric.ball (pos x) r ∩ range (pos (L := L))) := by
    rw [range_pos hin]
    exact ((convex_ball _ _).inter (convex_closedBall _ _)).isPreconnected
  refine ⟨_, ?_, isPreconnected_preimage_of_connectedFibers cpos.isClosedMap
    (fibres hin) hc inter_subset_right, fun _ hy ↦ hwv (hsub hy.1)⟩
  exact mem_of_superset (cpos.continuousAt (Metric.ball_mem_nhds (pos x) hr))
    fun _ hy ↦ ⟨hy, mem_range_self _⟩

private theorem localize (hw : WeaklyLuzin L) :
    ∃ D : Set ℂ, D ⊆ Metric.ball 0 1 ∧ WeaklyLuzin D := by
  obtain ⟨B, hb, hd⟩ := exists_countable_dense ℂ
  obtain ⟨c, hc⟩ : ∃ c : ℂ, ¬ (L ∩ Metric.ball c 1).Countable := by
    by_contra! h
    apply hw.1
    apply (hb.biUnion fun c _ ↦ h c).mono
    intro x hx
    obtain ⟨c, hcb, hxc⟩ := mem_iUnion₂.mp
      (show x ∈ ⋃ c ∈ B, Metric.ball c 1 from
        (Metric.dense_iff_iUnion_ball B |>.mp hd 1 one_pos).symm ▸ mem_univ x)
    exact mem_iUnion₂.mpr ⟨c, hcb, hx, hxc⟩
  let f (z : ℂ) := z - c
  have hf : Function.Injective f := fun _ _ h ↦ sub_left_inj.mp h
  refine ⟨f '' (L ∩ Metric.ball c 1), ?_, fun h ↦ hc ?_, ?_⟩
  · rintro _ ⟨z, ⟨_, hz⟩, rfl⟩
    simpa only [Metric.mem_ball, dist_zero_right, f, dist_eq_norm, sub_zero] using hz
  · exact (h.preimage hf).mono (subset_preimage_image _ _)
  intro S hs hn A ho ha
  have hsub : f ⁻¹' S ⊆ L :=
    (preimage_mono hs).trans ((preimage_image_eq _ hf).le.trans inter_subset_left)
  have hnc : ¬ (f ⁻¹' S).Countable := by
    intro h
    exact hn ((h.image f).mono fun y hy ↦ by
      obtain ⟨z, _, rfl⟩ := hs hy
      exact ⟨z, hy, rfl⟩)
  obtain ⟨p, hp, q, hq, he, hm⟩ := hw.2 _ hsub hnc A ho ha
  refine ⟨_, hp, _, hq, hf.ne he, ?_⟩
  have eq : unitDir (f p) (f q) (hf.ne he) = unitDir p q he := by
    apply Subtype.ext
    simp only [unitDir, f, sub_sub_sub_cancel_right]
  rwa [eq]

/-- The weakly Luzin hypothesis suffices for the counterexample in a model of MA + ¬CH. -/
public theorem reduction (hma : SetTheory.MartinsAxiom ∧ continuum.{0} ≠ aleph 1)
    (h : ∃ L : Set ℂ, WeaklyLuzin L) :
    ¬ PearlK06MaNotChPerfectlyNormalLcCompactMetric := by
  intro hmet
  obtain ⟨L, hin, hw⟩ := localize h.choose_spec
  have hk := compactSpace_filippovSet L
  have hm := hmet hma (FilippovSet L) hk inferInstance (normal hin hw) (local_conn hin)
  let := TopologicalSpace.metrizableSpaceMetric (FilippovSet L)
  exact not_secondCountable_filippovSet hin hw.1 inferInstance

private theorem directions {c : ZFSet.{0}} (hc : NatPairing c) (v : ℕ → S1) :
    ∃ d : ℕ → S1, ∀ n k : ℕ, ∀ m ∈ ZFSet.omega.{0},
      ZFSet.pair (ZFSet.pair (zfNat n) m) (zfNat k) ∈ c → d k = v n := by
  have hd (k : ℕ) : ∃ u : S1, ∀ n : ℕ, ∀ m ∈ ZFSet.omega.{0},
      ZFSet.pair (ZFSet.pair (zfNat n) m) (zfNat k) ∈ c → u = v n := by
    by_cases h : ∃ n : ℕ, ∃ m ∈ ZFSet.omega.{0},
        ZFSet.pair (ZFSet.pair (zfNat n) m) (zfNat k) ∈ c
    · obtain ⟨n, m, hm, h⟩ := h
      refine ⟨v n, ?_⟩
      intro n' m' hm' h'
      have he := hc.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hm⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n', hm'⟩) _ (zfNat_mem_omega k) h h'
      exact congrArg v (zfNat_injective (ZFSet.pair_injective he).1)
    exact ⟨v 0, fun n m hm he ↦ (h ⟨n, m, hm, he⟩).elim⟩
  choose d hd using hd
  exact ⟨d, fun n k ↦ hd k n⟩

private abbrev Indices := {x | x ∈ aleph1In (Set.univ : Set ZFSet.{0})}

private theorem indices_large : ¬ Indices.Countable := by
  intro h
  have h' : Countable (aleph1In (Set.univ : Set ZFSet.{0})) := countable_coe_iff.mpr h
  rw [← Cardinal.mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort, card_aleph1In_univ] at h'
  simp at h'

private theorem thin {α β : Type*} {A : Set α} (hu : ¬ A.Countable)
    (f : α → β) (hf : (f '' A).Countable) : ∃ v, ¬ {a ∈ A | f a = v}.Countable := by
  by_contra! h
  apply hu
  have hh : (⋃ v ∈ f '' A, {a ∈ A | f a = v}).Countable := hf.biUnion fun v _ ↦ h v
  apply hh.mono
  intro x hx
  simp only [mem_iUnion, mem_ofPred_eq]
  exact ⟨f x, mem_image_of_mem _ hx, hx, rfl⟩

private theorem decode (h : HypothesisIn (Set.univ : Set ZFSet.{0})) (v : ℕ → S1) :
    ∃ (d : ℕ → S1) (row : ZFSet.{0} → ℕ → Bool),
    ∀ A ⊆ Indices, ¬ A.Countable → ∀ n l : ℕ,
    ∃ a ∈ A, ∃ b ∈ A, ∃ k ≥ l, d k = v n ∧
      (∀ j < k, row a j = row b j) ∧ row a k ≠ row b k := by
  classical
  obtain ⟨c, _, hci, f, _, h⟩ := h
  obtain ⟨d, hd⟩ := directions hci v
  let row (a : ZFSet.{0}) (j : ℕ) := decide (apply (apply f a) (zfNat j) = ∅)
  refine ⟨d, row, ?_⟩
  intro A hs hu n l
  let pre (a : ZFSet.{0}) (j : Fin l) := row a j.val
  obtain ⟨w, hw⟩ := thin hu pre (Set.to_countable _)
  let Z := ZFSet.sep (fun a ↦ a ∈ A ∧ pre a = w) (aleph1In (Set.univ : Set ZFSet.{0}))
  have hz : ¬ IsCountableIn (Set.univ : Set ZFSet.{0}) Z := by
    intro hz
    have ht : Countable Z := by
      rw [isCountableIn_univ_iff] at hz
      rw [← Cardinal.mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
      simpa using hz
    have h' : {z | z ∈ Z}.Countable := countable_coe_iff.mp ht
    exact hw (h'.mono fun _ hx ↦ ZFSet.mem_sep.mpr ⟨hs hx.1, hx⟩)
  obtain ⟨a, ha, b, hb, m, hm, k, hk, hmk, he, hne⟩ := h _ (zfNat_mem_omega n)
    Z (Set.mem_univ _) ZFSet.sep_subset
    ((unbounded_aleph1_iff_not_isCountableIn (Set.mem_univ _) ZFSet.sep_subset).mpr hz)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨_, ha, ha'⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨_, hb, hb'⟩ := ZFSet.mem_sep.mp hb
  have hne' : row a k ≠ row b k := by simpa [row] using hne
  refine ⟨a, ha, b, hb, k, ?_, hd n k m hm hmk, ?_, hne'⟩
  · exact le_of_not_gt fun hk ↦ hne' (congrFun (ha'.trans hb'.symm) ⟨k, hk⟩)
  intro j hj
  simpa [row] using he _ (zfNat_mem_iff.mpr hj)


noncomputable section

private def weight (k : ℕ) : ℝ := (1 / 2 : ℝ) ^ (k * k)

private theorem weight_pos (k : ℕ) : 0 < weight k := by
  unfold weight
  positivity

private def digit (d : ℕ → S1) (x : ℕ → Bool) (k : ℕ) : ℂ :=
  if x k then (weight k : ℂ) * (d k).val else 0

private def draw (d : ℕ → S1) (x : ℕ → Bool) : ℂ := ∑' k, digit d x k

private def tail (d : ℕ → S1) (x : ℕ → Bool) (k : ℕ) : ℂ :=
  ∑' j, digit d x (j + (k + 1))

private theorem digit_bound (d : ℕ → S1) (x : ℕ → Bool) (k : ℕ) :
    ‖digit d x k‖ ≤ weight k := by
  have h := (weight_pos k).le
  unfold digit
  split
  · rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg h, norm_eq_of_mem_sphere (d k),
      mul_one]
  simpa using h

private theorem tail_bound (d : ℕ → S1) (x : ℕ → Bool) (k : ℕ) :
    ‖tail d x k‖ ≤ weight k * (1 / 2 : ℝ) ^ k := by
  let r : ℝ := 1 / 2
  have hr : 0 ≤ r := by norm_num [r]
  have hr' : r < 1 := by norm_num [r]
  have hs := (summable_geometric_of_lt_one hr hr').mul_left (weight k * r ^ (k + 1))
  have h (j : ℕ) : ‖digit d x (j + (k + 1))‖ ≤ weight k * r ^ (k + 1) * r ^ j := by
    refine (digit_bound _ _ _).trans ?_
    change r ^ ((j + (k + 1)) * (j + (k + 1))) ≤ r ^ (k * k) * r ^ (k + 1) * r ^ j
    rw [← pow_add, ← pow_add]
    exact pow_le_pow_of_le_one hr hr'.le (by nlinarith)
  have ht := Summable.of_nonneg_of_le (fun j ↦ norm_nonneg _) h hs
  refine (norm_tsum_le_tsum_norm ht).trans ((ht.tsum_le_tsum h hs).trans ?_)
  rw [tsum_mul_left, tsum_geometric_of_lt_one hr hr', pow_succ]
  unfold r
  norm_num
  linarith

private theorem draw_eq (d : ℕ → S1) (x : ℕ → Bool) (k : ℕ) :
    draw d x = (∑ j ∈ Finset.range k, digit d x j) + digit d x k + tail d x k := by
  have hs : Summable (digit d x) := by
    refine Summable.of_norm_bounded (summable_geometric_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)) ?_
    intro i
    exact (digit_bound d x i).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_mul_self i))
  have he := (hs.sum_add_tsum_nat_add (k + 1)).symm
  rwa [Finset.sum_range_succ] at he

private theorem close_dir {d : ℕ → S1} {x y : ℕ → Bool} {k : ℕ}
    (he : ∀ j < k, x j = y j) (hx : x k = false) (hy : y k = true) :
    dist ((draw d y - draw d x) / (weight k : ℂ)) (d k).val ≤ 2 * (1 / 2 : ℝ) ^ k := by
  have hs : (∑ j ∈ Finset.range k, digit d x j) = ∑ j ∈ Finset.range k, digit d y j :=
    Finset.sum_congr rfl fun j hj ↦ by simp [digit, he j (Finset.mem_range.mp hj)]
  have hpos := weight_pos k
  have hn : (weight k : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hpos.ne'
  have heq : (draw d y - draw d x) / (weight k : ℂ) - (d k).val =
      (tail d y k - tail d x k) / (weight k : ℂ) := by
    rw [draw_eq d y k, draw_eq d x k, hs]
    simp only [digit, hx, hy, Bool.false_eq_true, ↓reduceIte]
    field_simp
    ring
  rw [dist_eq_norm, heq, norm_div, Complex.norm_real, Real.norm_of_nonneg hpos.le,
    div_le_iff₀ hpos]
  refine (norm_sub_le _ _).trans ?_
  nlinarith [tail_bound d y k, tail_bound d x k]

end


private theorem open_arc {V : Set S1} (hV : IsOpen V) {u : S1} (hu : u ∈ V) :
    ∃ l : ℕ, ∀ k ≥ l, ∀ p q : ℂ,
      dist ((q - p) / (weight k : ℂ)) u.val ≤ 2 * (1 / 2 : ℝ) ^ k →
      ∃ hn : q ≠ p, unitDir p q hn ∈ V := by
  have ha : u.val ∈ planeSector 0 V 2 := by
    have hn := norm_eq_of_mem_sphere u
    have hne : u.val ≠ 0 := norm_ne_zero_iff.mp (by rw [hn]; exact one_ne_zero)
    refine ⟨by rw [Metric.mem_ball, dist_zero_right, hn]; norm_num, hne, ?_⟩
    rw [← unitDir_eq_of_eq (u := u) hne (by simp [hn])]
    exact hu
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp (isOpen_planeSector 0 hV 2) _ ha
  have hl := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
    (by norm_num)
  obtain ⟨l, hl⟩ := eventually_atTop.1 (hl.eventually_lt_const (half_pos hε))
  refine ⟨l, ?_⟩
  intro k hk p q h
  obtain ⟨_, hn, hv⟩ := he (Metric.mem_ball.mpr (h.trans_lt (by linarith [hl k hk])))
  have hne : q ≠ p := by
    rintro rfl
    exact hn (by simp)
  refine ⟨hne, ?_⟩
  have heq : unitDir p q hne = unitDir 0 ((q - p) / (weight k : ℂ)) hn := by
    apply unitDir_eq_of_eq
    rw [sub_zero, norm_div, Complex.norm_real, Real.norm_of_nonneg (weight_pos k).le,
      Complex.ofReal_div, div_mul_eq_mul_div, norm_mul_unitDir]
  rwa [heq]

/-- The uncountable set is a rapidly converging binary series. Its first differing
term controls the angle after thinning to a common long prefix. -/
public theorem planar (h : HypothesisIn (Set.univ : Set ZFSet.{0})) :
    ∃ L : Set ℂ, WeaklyLuzin L := by
  have : Nonempty S1 := ⟨⟨1, by simp⟩⟩
  obtain ⟨v, hv⟩ := exists_dense_seq S1
  obtain ⟨d, row, hr⟩ := decode h v
  let z (a : ZFSet.{0}) := draw d (row a)
  have hit (A : Set ZFSet.{0}) (hs : A ⊆ Indices) (hu : ¬ A.Countable)
      (V : Set S1) (ho : IsOpen V) (hne : V.Nonempty) :
      ∃ a ∈ A, ∃ b ∈ A, ∃ hn : z b ≠ z a, unitDir (z a) (z b) hn ∈ V := by
    obtain ⟨n, hn⟩ := hv.exists_mem_open ho hne
    obtain ⟨l, hl⟩ := open_arc ho hn
    obtain ⟨a, ha, b, hb, k, hk, hd, he, hne⟩ := hr A hs hu n l
    have ht := hl k hk
    rw [← hd] at ht
    cases hx : row a k
    · have hy : row b k = true := by simpa [hx] using hne
      exact ⟨a, ha, b, hb, ht _ _ (close_dir he hx hy)⟩
    have hy : row b k = false := by simpa [hx] using hne
    exact ⟨b, hb, a, ha, ht _ _ (close_dir (fun j hj ↦ (he j hj).symm) hy hx)⟩
  refine ⟨z '' Indices, ?_, ?_⟩
  · intro hc
    obtain ⟨w, hw⟩ := thin indices_large z hc
    obtain ⟨a, ha, b, hb, hn, _⟩ := hit {a ∈ Indices | z a = w}
      (fun _ h ↦ h.1) hw univ isOpen_univ univ_nonempty
    exact hn (hb.2.trans ha.2.symm)
  intro S hs hu V ho hne
  have hc : ¬ (Indices ∩ z ⁻¹' S).Countable := by
    intro hc
    apply hu
    apply (hc.image z).mono
    intro p hp
    obtain ⟨a, ha, rfl⟩ := hs hp
    exact ⟨a, ⟨ha, hp⟩, rfl⟩
  obtain ⟨a, ha, b, hb, hn, hd⟩ := hit _ inter_subset_left hc V ho hne
  exact ⟨_, ha.2, _, hb.2, hn, hd⟩

/-- The Filippov disk over the preserved array refutes the asserted implication. -/
public theorem disproved (h : (SetTheory.MartinsAxiomKappa (aleph 1) ∧
    continuum.{0} = aleph 2) ∧ HypothesisIn (Set.univ : Set ZFSet.{0})) :
    ¬ PearlK06MaNotChPerfectlyNormalLcCompactMetric :=
  reduction (martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h.1) (planar h.2)

end TopologyByExample.OpenProblems.Resolved.TbeOp1018
