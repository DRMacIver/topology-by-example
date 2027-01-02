/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Iterating coded ccc preorders read from the generic filter

The choice of order on a fixed carrier can use all the conditions in
the current generic filter. A surjection of the carrier onto the actual
iterand realizes its order and proves the chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Book

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W R : ZFSet.{u}}

/-- The order on codes is induced by a surjection onto a ccc poset. -/
structure Presentation (V : Set ZFSet.{u}) [TransitiveModel V] (W R : ZFSet.{u}) where
  /-- Interpreted poset. -/
  Q : ForcingPoset V
  /-- Decoding map. -/
  π : ZFSet.{u}
  mem : π ∈ V
  func : ZFSet.IsFunc W Q.P π
  top : apply π ∅ = Q.one
  onto : ∀ q ∈ Q.P, ∃ x ∈ W, apply π x = q
  order : ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y)
  ccc : HasCCC V Q

theorem Presentation.relCCC (D : Presentation V W R) : FSFrame.RelCCC V W R := by
  intro A hA hs ha
  have h := D.mem
  refine D.ccc.countable_of_incompatible hA (R := fun x q ↦ apply D.π x = q)
    (by zfdef) (fun x hx ↦ ⟨_, apply_mem_codomain D.func (hs hx), rfl⟩) ?_
  rintro x hx y hy _ _ _ _ rfl rfl ⟨p, hp, hpx, hpy⟩
  obtain ⟨z, hz, rfl⟩ := D.onto _ hp
  exact Classical.byContradiction fun h ↦ ha x hx y hy h ⟨z, hz, (D.order z hz x (hs hx)).2 hpx,
    (D.order z hz y (hs hy)).2 hpy⟩

theorem Presentation.preorder (D : Presentation V W R) (h0 : ∅ ∈ W) (hs : R ⊆ ZFSet.prod W W) :
    (∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R) ∧
    ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  refine ⟨fun ξ h ↦ (D.order ξ h ξ h).2 (.refl (apply_mem_codomain D.func h)), fun ξ h ↦
    (D.order ξ h _ h0).2 (D.top.symm ▸ D.Q.le_one _ (apply_mem_codomain D.func h)), ?_⟩
  intro ξ η ζ hx hy
  obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.1 (hs hx)
  have hζ := (ZFSet.pair_mem_prod.1 (hs hy)).2
  exact (D.order ξ hξ ζ hζ).2 (((D.order ξ hξ η hη).1 hx).trans ((D.order η hη ζ hζ).1 hy))

variable {M : CTM.{u}} (I : FSFrame M.carrier)
  {Φ : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], (ℕ → ZFSet.{u}) → Prop}
  {σ : ℕ → ZFSet.{u}}

/-- Parameters to the uniform formula, with one reserved slot for
the auxiliary empty name. -/
def params (R G α : ZFSet.{u}) (σ : ℕ → ZFSet.{u}) :=
  envCons R (envCons ∅ (envCons G (envCons α σ)))

/-- Every extension by a ccc stage supplies a relation defined by Φ,
and each such relation is presented by a ccc poset. -/
def Step (Φ : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], (ℕ → ZFSet.{u}) → Prop)
    (σ : ℕ → ZFSet.{u}) : Prop :=
  ∀ b, ∀ hb : b ∈ M.carrier, ∀ hf : ZFSet.IsFunc I.L I.names b, ∀ α, ∀ hα : α ∈ I.L,
    HasCCC M.carrier (I.before hb hf hα) → ∀ G, ∀ hg : IsGeneric (I.before hb hf hα) G,
      let V := (M.extend _ hg).carrier
      let g := genericSet (I.before hb hf hα) G
      (∃ R ∈ V, R ⊆ ZFSet.prod I.W I.W ∧ Φ V (params R g α σ)) ∧
      ∀ R ∈ V, R ⊆ ZFSet.prod I.W I.W → Φ V (params R g α σ) → Nonempty (Presentation V I.W R)

/-- A chosen order has the intended interpretation at all generics. -/
def Chosen (Φ : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], (ℕ → ZFSet.{u}) → Prop)
    (σ : ℕ → ZFSet.{u}) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hf : ZFSet.IsFunc I.L I.names b) {α : ZFSet.{u}} (hα : α ∈ I.L) : Prop :=
  ∀ G, ∀ hg : IsGeneric (I.before hb hf hα) G,
    let g := genericSet (I.before hb hf hα) G
    Φ (M.extend _ hg).carrier (params (I.eval (apply b α) g) g α σ)

variable {b α : ZFSet.{u}} {hb : b ∈ M.carrier} {hf : ZFSet.IsFunc I.L I.names b}
  {hα : α ∈ I.L}

theorem presented (hs : Step I Φ σ) (hc : HasCCC M.carrier (I.before hb hf hα))
    (h : Chosen I Φ σ hb hf hα) {G} (hg : IsGeneric (I.before hb hf hα) G) :
    Nonempty (Presentation (M.extend _ hg).carrier I.W
      (I.eval (apply b α) (genericSet (I.before hb hf hα) G))) :=
  (hs b hb hf α hα hc G hg).2 _
    (I.eval_mem_ext (N := (M.extend _ hg).carrier) (subset_genericExtension _ hg.one_mem)
      (apply_mem_codomain hf hα)
      (genericSet_mem_genericExtension _ hg.toIsFilter)) nameValue_subset (h G hg)

theorem stageCCC (hs : Step I Φ σ) (hc : HasCCC M.carrier (I.before hb hf hα))
    (h : Chosen I Φ σ hb hf hα) :
    I.StageCCC hb hf (pointPoset M.carrier) hα := by
  apply I.stageCCC_pointPoset hb hf hα
  intro _ G hg A hA ha
  obtain ⟨D⟩ := presented I hs hc h hg
  exact D.relCCC A hA ha.1 fun x hx y hy hn ↦ ha.2 x hx y hy hn

theorem good [I.AllPreorders] (hs : Step I Φ σ)
    (hc : HasCCC M.carrier (I.before hb hf hα)) (h : Chosen I Φ σ hb hf hα) :
    I.Good α (I.le b α) (apply b α) := by
  apply FSFrame.AllPreorders.good
  apply (I.iter_isPreorder_iff hb hf (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hf hα)).2
  intro G hg
  obtain ⟨D⟩ := presented I hs hc h hg
  exact D.preorder I.zero nameValue_subset

/-- The iteration and its full chain condition, with the whole generic
filter used as a parameter to the formula for each iterand. -/
theorem exists_book (hΦ : TreePoset.Uniform Φ) (hσ : ∀ i, σ i ∈ M.carrier)
    (hs : Step I Φ σ) :
    ∃ b, ∃ hb : b ∈ M.carrier, ∃ hf : ZFSet.IsFunc I.L I.names b,
      HasCCC M.carrier (I.poset b hb hf I.L (ZFSet.mem_insert _ _)) ∧
      ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hf hα) ∧ Chosen I Φ σ hb hf hα := by
  obtain ⟨φ, hφ⟩ := hΦ
  let Ψ (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) := Realize V φ ρ
  have hΨ : PureFormula Ψ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A, ha, he⟩ := I.exists_definable_with_generic hΨ hσ
  let B (α l F : ZFSet.{u}) := A α l F I.emptyName
  have hB : Definable3 M.carrier B := by
    have hd := (DefinablePred.eq_const (trans I.names_mem I.emptyName_mem) 0).and
      (ha.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0))
    refine hd.ex.of_iff fun ρ _ ↦ ?_
    change (∃ x ∈ M.carrier, x = I.emptyName ∧ A (ρ 0) (ρ 1) (ρ 2) x) ↔ _
    exact ⟨fun ⟨_, _, hx, h⟩ ↦ by subst_vars; exact h,
      fun h ↦ ⟨_, trans I.names_mem I.emptyName_mem, rfl, h⟩⟩
  obtain ⟨C, hc, hu, hC⟩ := FSBook.exists_choice I.names_mem I.emptyName_mem hB
  obtain ⟨book, hm, hf, hb⟩ := I.exists_dynamic_book I.emptyName_mem hc
    fun α hα l hl ↦ hu α (trans I.L_mem hα) l hl
  have hsel (α) (hα : α ∈ I.L) :
      HasCCC M.carrier (I.before hm hf hα) ∧ Chosen I Φ σ hm hf hα := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
    have hccc := I.ccc hm hf α (ZFSet.mem_insert_of_mem _ hα) fun β hβ h ↦
      stageCCC I hs (ih β h hβ).1 (ih β h hβ).2
    have ha (G) (hg : IsGeneric (I.before hm hf hα) G)
        (R) (hr : R ∈ (M.extend _ hg).carrier) :
        Ψ (M.extend _ hg).carrier (envCons R
          (envCons (I.eval I.emptyName (genericSet (I.before hm hf hα) G))
            (envCons (genericSet (I.before hm hf hα) G) (envCons α σ)))) ↔
        Φ (M.extend _ hg).carrier (params R (genericSet (I.before hm hf hα) G) α σ) := by
      have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
      have hev (g) : I.eval I.emptyName g = ∅ := by
        refine ZFSet.ext fun x ↦ ⟨fun hp ↦ ?_, fun hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
        obtain ⟨hx, t, ht, _⟩ := mem_nameValue.1 hp
        have he : apply I.emptyName x = ∅ := (apply_eq_of_mem (isFunction_of_isFunc
          (I.isFunc_of_mem_names I.emptyName_mem)) (ZFSet.pair_mem_prod.2
            ⟨hx, ZFSet.mem_singleton.2 rfl⟩))
        exact (ZFSet.notMem_empty t (he ▸ ht)).elim
      rw [hev]
      exact hφ _ _ fun
        | 0 => hr
        | 1 => empty_mem _
        | 2 => genericSet_mem_genericExtension _ hg.toIsFilter
        | 3 => hv (trans I.L_mem hα)
        | i + 4 => hv (hσ i)
    obtain ⟨F, hF, h⟩ := I.exists_name_with_generic hm hf hΨ hσ hα hccc I.emptyName_mem (by
      intro G hg
      obtain ⟨R, hr, hs', hh⟩ := (hs book hm hf α hα hccc G hg).1
      exact ⟨R, hr, hs', (ha G hg R hr).2 hh⟩)
    have h' := hC _ _ _ (hb α hα) ⟨F, hF,
      (he book hm hf α hα F hF _ I.emptyName_mem).2 h⟩
    have hk := (he book hm hf α hα _ (apply_mem_codomain hf hα) _ I.emptyName_mem).1 h'
    refine ⟨hccc, fun G hg ↦ (ha G hg _ ?_).1 (hk G hg)⟩
    exact I.eval_mem_ext (N := (M.extend _ hg).carrier) (subset_genericExtension _ hg.one_mem)
      (apply_mem_codomain hf hα)
      (genericSet_mem_genericExtension _ hg.toIsFilter)
  exact ⟨book, hm, hf, I.ccc hm hf _ (ZFSet.mem_insert _ _) fun α hα _ ↦
    stageCCC I hs (hsel α hα).1 (hsel α hα).2, hsel⟩

assert_standard_axioms exists_book

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Book
