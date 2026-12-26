/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.StageTask

/-!
# The iteration in which all tasks are done

We carry out the induction over the stages. The hypothesis `Solvable` is about single models: in the
extension of an intermediate model by the iteration constructed there, in which all earlier tasks
have been done, there is an ultrafilter with the property required at the next stage. Under this
hypothesis the iteration does the tasks of all stages.

* `Solvable`: ultrafilters exist in the models which occur.
* `exists_iteration_allTree`: the iteration in which all tasks are done.
* `AllTree.holds`: the ultrafilters in the extensions by its stages have the required properties.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting

variable {M N : CTM.{u}} {κ κ₀ b j B e S f c : ZFSet.{u}} {hκ : κ ∈ M.carrier}
  {hκ₀ : κ₀ ∈ M.carrier} {H : Set ZFSet.{u}} {Z : ForcingPoset M.carrier} {φ : Fm}
  {π : ℕ → ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {D : GuideData N.carrier}
  {Q : ForcingPoset N.carrier}

/-! ### Names and conditions of the stages -/

/-- Every condition of a stage is equivalent to one in `B`. -/
theorem coreDense_stage (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hF : Follows D (genericFrame h hκo hb Z) R)
    (hD : D.IsIteration) (hi : D.Cut j) (hQ : D.IsStage j Q) : CoreDense Q B := by
  intro p hp
  rw [hQ.P_eq] at hp
  obtain ⟨r, hr, h3, h4, -⟩ := hD.exists_thin hF hi hp
  have hr' := (D.mem_thin.mp hr).1
  exact ⟨r, hQ.P_eq ▸ hr', (hc.thin h hκo hb hF hD hi).1 hr, (hQ.le_iff _ _).mpr ⟨hr', hp, h3⟩,
    (hQ.le_iff _ _).mpr ⟨hp, hr', h4⟩⟩

/-- Every set of natural numbers in the extension by a stage has a name in `B`. -/
theorem namedIn_stage (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hF : Follows D (genericFrame h hκo hb Z) R)
    (hD : D.IsIteration) (hi : D.Cut j) (hbi : D.b ⊆ j) (hQ : D.IsStage j Q) : NamedIn Q B := by
  intro G hG A hA hAω
  obtain ⟨a, ha, -, rfl⟩ := exists_ev_eq hG omega_mem hA hAω
  obtain ⟨a', ha', h1⟩ := hF.exists_thinName hD hi hbi hQ ha
  obtain ⟨h2, h3⟩ := hc.thin h hκo hb hF hD hi
  have haN : a' ∈ N.carrier := h.sub (trans hc.hull.mem (h3 ha'))
  obtain ⟨h4, h5⟩ := h1 _ (hG.subset hG.one_mem)
  refine ⟨a', mem_stageNames.mpr ⟨h3 ha', fun z hz ↦ ?_⟩,
    (h5.subset hG ha hG.one_mem).antisymm (h4.subset hG haN hG.one_mem)⟩
  obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_thinNames hi.mem).mp ha').2.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_inter.mpr ⟨hQ.P_eq ▸ (D.mem_thin.mp hp).1, h2 hp⟩⟩

/-! ### All tasks -/

/-- At each stage in `S` above the base, the iterand is a poset of trees guided by an ultrafilter
which does the task. -/
@[expose] def AllTree (D : GuideData N.carrier) (H : Set ZFSet.{u}) (B e S f : ZFSet.{u}) (φ : Fm)
    (π : ℕ → ZFSet.{u}) : Prop :=
  ∀ j ∈ D.κ, j ∈ S → j ∉ D.b → ∀ Q, D.IsStage j Q →
    ∃ K, IsTreeName (Recipe N H B e (fmTask B S f φ π)) j Q K ∧
      fmTask B S f φ π j (ZFSet.pair Q.P Q.le) K ∧
        (∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x) ∧
          ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x

/-- **The hypothesis on single models.** Let `N` be the model with generic patterns on `j`, and let
`D` be the iteration of length `j` with the first suitable ultrafilters in `N`. If all tasks before
`j` are done, then every extension of `N` by `D` contains an ultrafilter such that the formula, with
the parameter `c` of the stage `j`, holds for all names which give exactly this ultrafilter. -/
@[expose] def Solvable (M : CTM.{u}) (κ₀ : ZFSet.{u}) (Z : ForcingPoset M.carrier)
    (b B e S f : ZFSet.{u}) (φ : Fm) (π : ℕ → ZFSet.{u}) : Prop :=
  ∀ (j : ZFSet.{u}) (hj : j ∈ M.carrier) (hjo : ZFSet.IsOrdinal j) (hbj : b ∈ insert j j),
    j ∈ κ₀ → j ∈ S → ∀ (N : CTM.{u}) (H : Set ZFSet.{u}) (h : IsPatternModel M N j hj H)
      (D : GuideData N.carrier),
      Follows D (genericFrame h hjo hbj Z) (Recipe N H B e (fmTask B S f φ π)) → D.IsIteration →
        AllTree D H B e S f φ π → ∀ Q : ForcingPoset N.carrier, D.IsStage j Q →
          ∀ c, ZFSet.pair j c ∈ f → ∀ G (hG : IsGeneric Q G),
            ∃ U, IsUltrafilterIn (N.extend Q hG).carrier U ∧ (∀ A ∈ U, A ⊆ ZFSet.omega) ∧
              ∀ K ∈ N.carrier, (∀ a ∈ stageNames B (Q.P ∩ B),
                (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ↔ ev G ZFSet.omega a ∈ U) →
                  Fm.Holds (coreFilter G B) K φ (stageEnv B (Q.P ∩ B) c π)

/-- **All tasks are done.** -/
theorem allTree_of_solvable (hc : Catalogue M κ₀ hκ₀ Z B e) (hκ₀o : ZFSet.IsOrdinal κ₀)
    (hb1 : b ⊆ {∅}) (hZ : HasCCC M.carrier Z) (hS : S ∈ M.carrier) (hf : f ∈ M.carrier)
    (hfS : ∀ j ∈ κ₀, j ∈ S → ∃ c, ZFSet.pair j c ∈ f) (hπ : ∀ i, π i ∈ M.carrier)
    (hsol : Solvable M κ₀ Z b B e S f φ π) (κ : ZFSet.{u}) (hκκ : κ ∈ insert κ₀ κ₀)
    (hκ : κ ∈ M.carrier) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (N : CTM.{u})
    (H : Set ZFSet.{u}) (h : IsPatternModel M N κ hκ H) (D : GuideData N.carrier)
    (hF : Follows D (genericFrame h hκo hb Z) (Recipe N H B e (fmTask B S f φ π)))
    (hD : D.IsIteration) : AllTree D H B e S f φ π := by
  induction κ using ZFSet.inductionOn generalizing N H with
  | h κ ih =>
  intro j hjD hjS hjb Q hQ
  have hbb : D.b = b := hF.base
  have hDκ : D.κ = κ := hF.length
  rw [hbb] at hjb
  rw [hDκ] at hjD
  have hκκ' : κ ⊆ κ₀ := (ZFSet.mem_insert_iff.mp hκκ).elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hκ₀o.isTransitive _ ·)
  have hj : j ∈ M.carrier := trans hκ hjD
  have hjo := hκo.mem hjD
  have hbo : ZFSet.IsOrdinal b := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ hκo) hκo.mem
  have hbj : b ∈ insert j j := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hbo hjo with h1 | h1 | h1
    · exact ZFSet.mem_insert_of_mem _ h1
    · exact ZFSet.mem_insert_iff.mpr (.inl h1)
    · exact (hjb h1).elim
  have hbj' : b ⊆ j := (ZFSet.mem_insert_iff.mp hbj).elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hjo.isTransitive _ ·)
  have hcκ := hc.cut hκ hκκ'
  have hjκ := hκo.isTransitive _ hjD
  obtain ⟨N', h', -⟩ := h.exists_cut hj hjκ
  have hB := hc.hull.mem
  obtain ⟨D', hF', hD', hstep⟩ := exists_intermediate_iteration (Task' := fmTask B S f φ π) hcκ h h'
    hκo hjD hb hbj hb1 hZ hF hD
    (definable_fmTask (h'.sub hB) (h'.sub hS) (h'.sub hf) fun i ↦ h'.sub (hπ i))
    (tasksAgree_groundTask hB (h'.sub hB) fun _ _ _ _ _ _ ↦ Iff.rfl)
  have hcj := hcκ.cut hj hjκ
  have hall := ih j hjD (ZFSet.mem_insert_of_mem _ (hκκ' hjD)) hj hjo hbj N' _ h' D' hF' hD'
  have hDκ' : D'.κ = j := hF'.length
  have hbb' : D'.b = b := hF'.base
  have hcut : D'.Cut j := by
    have := D'.cut_top
    rwa [hDκ'] at this
  obtain ⟨Q', hQ', -⟩ := (hD'.good hcut).exists_stage hcut
  obtain ⟨c, hcf⟩ := hfS j (hκκ' hjD) hjS
  exact hstep Q Q' hQ hQ' (exists_fmTask (h'.isHull hc.hull)
    (namedIn_stage hcj h' hjo hbj hF' hD' hcut (hbb' ▸ hbj') hQ')
    (coreDense_stage hcj h' hjo hbj hF' hD' hcut hQ') (fun i ↦ h'.sub (hπ i)) hjS (h'.sub hf) hcf
    (hsol j hj hjo hbj (hκκ' hjD) hjS N' _ h' D' hF' hD' hall Q' hQ' c hcf))

/-- **The iteration in which all tasks are done.** -/
theorem exists_iteration_allTree (h : IsPatternModel M N κ hκ H) (hc : Catalogue M κ hκ Z B e)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hb1 : b ⊆ {∅}) (hZ : HasCCC M.carrier Z)
    (hS : S ∈ M.carrier) (hf : f ∈ M.carrier) (hfS : ∀ j ∈ κ, j ∈ S → ∃ c, ZFSet.pair j c ∈ f)
    (hπ : ∀ i, π i ∈ M.carrier) (hsol : Solvable M κ Z b B e S f φ π) :
    ∃ D : GuideData N.carrier,
      Follows D (genericFrame h hκo hb Z) (Recipe N H B e (fmTask B S f φ π)) ∧ D.IsIteration ∧
        AllTree D H B e S f φ π := by
  obtain ⟨D, hF, hD⟩ := exists_recipe_iteration h hc hκo hb hb1 hZ
    (definable_fmTask (φ := φ) (h.sub hc.hull.mem) (h.sub hS) (h.sub hf) fun i ↦ h.sub (hπ i))
  exact ⟨D, hF, hD, allTree_of_solvable hc hκo hb1 hZ hS hf hfS hπ hsol κ (ZFSet.mem_insert _ _) hκ
    hκo hb N H h D hF hD⟩

/-- **The ultrafilter of a stage has the required property.** Let `G` be generic for the stage `j`.
The iterand is given by a name `K` for an ultrafilter, and the formula holds for `K`. -/
theorem AllTree.holds (hall : AllTree D H B e S f φ π) (hc : Catalogue M κ hκ Z B e)
    (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ)
    (hF : Follows D (genericFrame h hκo hb Z) R) (hD : D.IsIteration) (hf : f ∈ M.carrier)
    (hπ : ∀ i, π i ∈ M.carrier) (hj : j ∈ D.κ) (hjS : j ∈ S) (hjb : j ∉ D.b)
    (hQ : D.IsStage j Q) : ∃ K, NamesUltrafilter Q K ∧
      (∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x) ∧
      (∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x) ∧
      ∀ G (hG : IsGeneric Q G), ∃ c, ZFSet.pair j c ∈ f ∧
        (∀ a ∈ stageNames B (Q.P ∩ B), (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ↔
          ev G ZFSet.omega a ∈ family N Q hG K) ∧
        Fm.Holds (coreFilter G B) K φ (stageEnv B (Q.P ∩ B) c π) := by
  obtain ⟨K, hK, ht, h1, h2⟩ := hall j hj hjS hjb Q hQ
  have hcut := D.cut_top.of_mem hj
  have hB := h.sub hc.hull.mem
  refine ⟨K, hK.names, h1, h2, fun G hG ↦ ?_⟩
  obtain ⟨h3, c, h4, h5, h6⟩ := holds_of_fmTask hB (coreDense_stage hc h hκo hb hF hD hcut hQ)
    (fun i ↦ h.sub (hπ i)) (h.sub hf) hK.names.1 ht hG
  exact ⟨c, h4, ((holds_ultraFm hB (namedIn_stage hc h hκo hb hF hD hcut
    (GuideData.base_subset hcut.ord hjb) hQ) hG hK.names.1 h3).mp h5).2, h6⟩

end TopologyByExample.Forcing.EightModels

end
