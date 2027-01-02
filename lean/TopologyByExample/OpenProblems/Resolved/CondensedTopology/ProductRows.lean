/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductBook
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The tower of the open splitting iteration

The Mathias reals of the stages form a tower. Each of them decides all sets of natural numbers of
the model of its stage. The other real of a stage splits all convergent sequences of this model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit

/-- An iteration of length `ν` which follows the rule, and a generic filter. -/
structure Run (M : CTM.{u}) (ν R : ZFSet.{u}) where
  nmem : ν ∈ M.carrier
  ord : ZFSet.IsOrdinal ν
  rmem : R ∈ M.carrier
  /-- The sequence of the names of the iterands. -/
  book : ZFSet.{u}
  mem : book ∈ M.carrier
  func : ZFSet.IsFunc (frame M nmem ord rmem).L (frame M nmem ord rmem).names book
  follows : ∀ β (hβ : β ∈ (frame M nmem ord rmem).L), Follows (frame M nmem ord rmem) mem func hβ
  /-- The generic filter of the whole iteration. -/
  G : Set ZFSet.{u}
  generic : IsGeneric ((frame M nmem ord rmem).poset book mem func ν (ZFSet.mem_insert _ _)) G

namespace Run

variable {M : CTM.{u}} {ν R α β ξ : ZFSet.{u}} (S : Run M ν R)

/-- The frame. -/
abbrev I : FSFrame M.carrier := frame M S.nmem S.ord S.rmem

/-- The stages of the iteration. -/
abbrev P (hα : α ∈ insert ν ν) : ForcingPoset M.carrier := S.I.poset S.book S.mem S.func α hα

theorem sub (S : Run M ν R) (hα : α ∈ insert ν ν) : α ⊆ ν := S.I.stage_subset hα

theorem res_generic (hα : α ∈ insert ν ν) : IsGeneric (S.P hα) (S.I.res S.G α) :=
  S.I.iter_generic_restrict S.mem S.func (ZFSet.mem_insert _ _) hα (S.sub hα) S.generic

/-- The model of a stage. -/
def N (hα : α ∈ insert ν ν) : CTM.{u} := M.extend _ (S.res_generic hα)

/-- The generic set of the whole iteration. -/
def g : ZFSet.{u} := genericSet (S.P (ZFSet.mem_insert ν ν)) S.G

theorem base (hα : α ∈ insert ν ν) : M.carrier ⊆ (S.N hα).carrier :=
  subset_genericExtension _ (S.res_generic hα).one_mem

theorem mono (hα : α ∈ insert ν ν) (hβ : β ∈ insert ν ν) (h : β ⊆ α) :
    (S.N hβ).carrier ⊆ (S.N hα).carrier :=
  S.I.extend_subset S.mem S.func hα hβ h (S.res_generic hβ) (S.res_generic hα)
    (S.I.res_res hβ hα h S.G)

/-- The Mathias real of a stage. -/
def Y (ξ : ZFSet.{u}) : ZFSet.{u} := row S.I.W S.g ξ

/-- The splitting list of a stage. -/
def O (ξ : ZFSet.{u}) : ZFSet.{u} := opens S.I.W S.g ξ

private theorem mem_row' {I : FSFrame M.carrier} {g n : ZFSet.{u}} : n ∈ row I.W g ξ ↔
    n ∈ ZFSet.omega ∧ ∃ w ∈ I.coord g ξ, n ∈ pairFst (pairFst w) := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
  · rintro ⟨p, hp, w, hw, h, hn⟩
    exact ⟨w, ZFSet.mem_sep.2 ⟨hw, p, hp, h⟩, hn⟩
  · rintro ⟨w, hw, hn⟩
    obtain ⟨hw, p, hp, h⟩ := ZFSet.mem_sep.1 hw
    exact ⟨p, hp, w, hw, h, hn⟩

private theorem mem_opens' {I : FSFrame M.carrier} {g z : ZFSet.{u}} : z ∈ opens I.W g ξ ↔
    z ∈ ZFSet.prod ZFSet.omega rndBinSeqs ∧ ∃ w ∈ I.coord g ξ, z ∈ pairSnd (pairFst w) := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
  · rintro ⟨p, hp, w, hw, h, hn⟩
    exact ⟨w, ZFSet.mem_sep.2 ⟨hw, p, hp, h⟩, hn⟩
  · rintro ⟨w, hw, hn⟩
    obtain ⟨hw, p, hp, h⟩ := ZFSet.mem_sep.1 hw
    exact ⟨p, hp, w, hw, h, hn⟩

private theorem coord_eq (hα : α ∈ insert ν ν) (hξ : ξ ∈ α) :
    S.I.coord (genericSet (S.P hα) (S.I.res S.G α)) ξ = S.I.coord S.g ξ :=
  S.I.coord_res (ZFSet.mem_insert _ _) hα (S.sub hα) hξ S.generic

/-- The earlier rows can be read from the generic set of a stage. -/
theorem row_eq (hα : α ∈ insert ν ν) (hξ : ξ ∈ α) :
    row S.I.W (genericSet (S.P hα) (S.I.res S.G α)) ξ = S.Y ξ := by
  ext n
  rw [Y, mem_row', mem_row', S.coord_eq hα hξ]

theorem opens_eq (hα : α ∈ insert ν ν) (hξ : ξ ∈ α) :
    opens S.I.W (genericSet (S.P hα) (S.I.res S.G α)) ξ = S.O ξ := by
  ext n
  rw [O, mem_opens', mem_opens', S.coord_eq hα hξ]

/-- The stems of the labels are finite sets of the intended kind. -/
theorem stem_subset {w : ZFSet.{u}} (hw : w ∈ S.I.W) : pairFst (pairFst w) ⊆ ZFSet.omega ∧
    pairSnd (pairFst w) ⊆ ZFSet.prod ZFSet.omega rndBinSeqs := by
  rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
  · rw [pairFst_empty, pairFst_empty, pairSnd_empty]
    exact ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩
  · obtain ⟨σ, hσ, ρ, -, rfl⟩ := ZFSet.mem_prod.1 hw
    obtain ⟨s, hs, a, ha, rfl⟩ := ZFSet.mem_prod.1 hσ
    simp only [pairFst_pair, pairSnd_pair]
    exact ⟨subset_of_mem_finSubsetsIn omega_mem hs,
      subset_of_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem) ha⟩

/-- **The reals of a stage.** -/
theorem stage (hβ : β ∈ ν) : IsInfiniteSubOmega (S.Y β) ∧
    (∀ A ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier, A ⊆ ZFSet.omega →
      AlmostSubset (S.Y β) A ∨ AlmostSubset (S.Y β) (ZFSet.omega \ A)) ∧
    ((∃ U ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier,
      Ultra (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier U ∧ ∀ ξ ∈ β, S.Y ξ ∈ U) →
        ∀ ξ ∈ β, AlmostSubset (S.Y β) (S.Y ξ)) ∧
    SplitsOld (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier (S.O β) := by
  have hβ' := ZFSet.mem_insert_of_mem ν hβ
  have hK := S.res_generic hβ'
  have hr := S.follows β hβ _ hK
  have hgood := (S.follows β hβ).good
  obtain ⟨-, hH, -, hup, hd, hm⟩ := S.I.stage_filter hβ (ZFSet.mem_insert _ _) hβ
    hgood S.generic hK
  have h := hr.reals (S.base hβ' S.I.W_mem) hH hup hd hm (Y := S.Y β) (O := S.O β)
    (fun n ↦ mem_row'.trans ⟨And.right, fun ⟨w, hw, hn⟩ ↦
      ⟨(S.stem_subset (hH hw)).1 hn, w, hw, hn⟩⟩)
    (fun n ↦ mem_opens'.trans ⟨And.right, fun ⟨w, hw, hn⟩ ↦
      ⟨(S.stem_subset (hH hw)).2 hn, w, hw, hn⟩⟩)
  have he (ξ) (hξ : ξ ∈ β) := S.row_eq hβ' hξ
  refine ⟨h.1, h.2.1, fun ⟨U, hU, hu, hUξ⟩ ξ hξ ↦ ?_, h.2.2.2⟩
  have := h.2.2.1 ⟨U, hU, hu, fun ξ hξ ↦ by rw [he ξ hξ]; exact hUξ ξ hξ⟩ ξ hξ
  rwa [he ξ hξ] at this

/-- A row belongs to each later model. -/
theorem Y_mem (hα : α ∈ insert ν ν) (hξ : ξ ∈ α) : S.Y ξ ∈ (S.N hα).carrier := by
  rw [← S.row_eq hα hξ]
  exact row_mem (S.base hα S.I.W_mem)
    (genericSet_mem_genericExtension _ (S.res_generic hα).toIsFilter)
    (S.base hα (trans (S.I.stage_mem hα) hξ))

/-- **The Mathias reals form a tower.** -/
theorem tower (hβ : β ∈ ν) (hξ : ξ ∈ β) : AlmostSubset (S.Y β) (S.Y ξ) := by
  induction β using ZFSet.inductionOn generalizing ξ with
  | _ β ih =>
  have hβ' := ZFSet.mem_insert_of_mem ν hβ
  have hβν := S.ord.isTransitive _ hβ
  have ho := S.ord.mem hβ
  refine (S.stage hβ).2.2.1 ?_ ξ hξ
  have hK := S.res_generic hβ'
  have hβm : β ∈ (S.N hβ').carrier := S.base hβ' (trans S.nmem hβ)
  have hWm := S.base hβ' S.I.W_mem
  have hgm : genericSet (S.P hβ') (S.I.res S.G β) ∈ (S.N hβ').carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  let g' := genericSet (S.P hβ') (S.I.res S.G β)
  obtain ⟨U, hU, hu, h⟩ := exists_ultra (V := (S.N hβ').carrier) hβm
    (P := fun i n ↦ n ∈ row S.I.W g' i) (by unfold row pairFst; zfdef) fun F hF k hk ↦ by
      have hFβ := subset_of_mem_finSubsetsIn hβm hF
      have hYF (i) (hi : i ∈ F) : row S.I.W g' i = S.Y i := S.row_eq hβ' (hFβ hi)
      have hfin : {x | x ∈ F}.Finite := finite_of_mem_finSubsetsIn hβm hF
      by_cases hne : F = ∅
      · subst F
        exact ⟨_, ZFSet.omega_succ hk, ZFSet.mem_insert _ _,
          fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
      obtain ⟨m, hmF, hmax⟩ : ∃ m ∈ F, ∀ i ∈ F, i ∈ insert m m := by
        rcases exists_last_mem (S := F) ((mem_finSubsetsIn hβm).1 hF).2.2
          (fun γ hγ ↦ ho.mem (hFβ hγ)) with h | ⟨m, hm, -, h⟩
        · exact (hne ((ZFSet.eq_empty _).2 fun x hx ↦ h x hx hx)).elim
        · exact ⟨m, hm, fun i hi ↦ h i hi hi⟩
      have hsub (i) (hi : i ∈ F) : AlmostSubset (S.Y m) (S.Y i) := by
        rcases ZFSet.mem_insert_iff.1 (hmax i hi) with rfl | him
        · exact .of_subset fun _ h ↦ h
        · exact ih m (hFβ hmF) (hβν (hFβ hmF)) him
      choose! N hN hNi using hsub
      obtain ⟨B, hB, hBN⟩ := exists_omega_bound_finite (T := insert k (N '' {x | x ∈ F}))
        ((hfin.image N).insert k) (by
          rintro x (rfl | ⟨i, hi, rfl⟩)
          exacts [hk, hN i hi])
      obtain ⟨n, hn, hBn⟩ := (S.stage (hβν (hFβ hmF))).1.2 B hB
      have hnw := (S.stage (hβν (hFβ hmF))).1.1 hn
      have hno := isOrdinal_omega.mem hnw
      refine ⟨n, hnw, hno.mem_trans (hBN k (.inl rfl)) hBn, fun i hi ↦ ?_⟩
      rw [hYF i hi]
      exact hNi i hi n hn (hno.mem_trans (hBN _ (.inr ⟨i, hi, rfl⟩)) hBn)
  exact ⟨U, hU, hu, fun ξ hξ ↦ by
    have h := h ξ hξ
    rw [S.row_eq hβ' hξ] at h
    rwa [show S.Y ξ = ZFSet.sep (fun n ↦ n ∈ S.Y ξ) ZFSet.omega from ZFSet.ext fun n ↦
      ⟨fun hn ↦ ZFSet.mem_sep.2 ⟨(S.stage (hβν hξ)).1.1 hn, hn⟩,
        fun hn ↦ (ZFSet.mem_sep.1 hn).2⟩]⟩

end Run

end TopologyByExample.Forcing.ProductModel
