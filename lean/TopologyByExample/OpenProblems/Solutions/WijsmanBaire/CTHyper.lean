/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTDefs
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Vietoris

/-!
# The Vietoris hyperspace of the Cao–Tomita space is not Baire

Let `X = ctSet A` be the Cao–Tomita space (see `CTDefs.lean`), where the sets `A z` are
pairwise disjoint, cofinal, and consist of elements of the form `γ*`. We show that the Vietoris
hyperspace of nonempty closed subsets of `X` is not a Baire space
(`not_baireSpace_vietoris_ctSet`).

This is Claim 3.3.2 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly). The paper describes a
winning strategy for the first player of the Choquet game and appeals to the game
characterization of Baire spaces. We instead write down countably many dense open sets with
empty intersection, which avoids the game characterization; the combinatorics is the paper's.

For a finite set `S` of points of the ambient space and `ℓ : ℕ`, let `⟨S, ℓ⟩` be the set of
closed sets contained in the union of the length-`ℓ` cylinders around the points of `S` and
meeting each of them. Call `S` *good at level `m`* if all points of `S` have the same `K`-entry
`δ` at `m`, every earlier `K`-entry of a point of `S` is below `δ`, and changing the `ℕ`-entry
at `m` of a point of `S` to any `k < m` gives (up to level `m`) another point of `S`. The set
`G n` is the union of the `⟨S, m + 1⟩` with `n ≤ m` and `S` good at level `m`. Each `G n` is open
and dense. If `F` belonged to every `G n`, all points of `F` would have the same `f*`, hence the
same label `z`; at a level `m` beyond which `z k < k`, goodness produces a point `(x, g)` of `F`
with `x m = z m`, contradicting `z ∈ I_x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology PiNat Function

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

variable {K : Type*} [LinearOrder K] {A : (ℕ → ℕ) → Set K}

/-- The basic Vietoris set `⟨S, ℓ⟩`. -/
def basicSet (A : (ℕ → ℕ) → Set K) (S : Set (Amb K)) (ℓ : ℕ) :
    Set (VietorisHyperspace (ctSet A)) :=
  {F | (∀ x ∈ F.val, ∃ s ∈ S, x.val ∈ cylinder s ℓ) ∧ ∀ s ∈ S, ∃ x ∈ F.val, x.val ∈ cylinder s ℓ}

/-- `S` is good at level `m`. -/
def GoodAt (S : Set (Amb K)) (m : ℕ) : Prop :=
  (∃ δ, ∀ s ∈ S, (s m).fv = δ ∧ ∀ i < m, (s i).fv < δ) ∧
    ∀ s ∈ S, ∀ k < m, ∃ s' ∈ S, (∀ i < m, s' i = s i) ∧ (s' m).yv = k

/-- The open sets `G n`. -/
def goodOpen (A : (ℕ → ℕ) → Set K) (n : ℕ) : Set (VietorisHyperspace (ctSet A)) :=
  {F | ∃ m, n ≤ m ∧ ∃ S : Set (Amb K), S.Finite ∧ GoodAt S m ∧ F ∈ basicSet A S (m + 1)}

theorem isOpen_basicSet {S : Set (Amb K)} (hS : S.Finite) (ℓ : ℕ) :
    IsOpen (basicSet A S ℓ) := by
  have : basicSet A S ℓ = {F | F.val ⊆ {x : ctSet A | ∃ s ∈ S, x.val ∈ cylinder s ℓ}} ∩
      ⋂ s ∈ S, {F | (F.val ∩ {x : ctSet A | x.val ∈ cylinder s ℓ}).Nonempty} := by
    ext F
    simp only [basicSet, mem_inter_iff, mem_ofPred_eq, mem_iInter]
    exact ⟨fun h => ⟨h.1, fun s hs => (h.2 s hs).elim fun x hx => ⟨x, hx⟩⟩,
      fun h => ⟨h.1, fun s hs => (h.2 s hs).elim fun x hx => ⟨x, hx⟩⟩⟩
  rw [this]
  refine (isOpen_upper ?_).inter (hS.isOpen_biInter fun s _ => isOpen_lower ?_)
  · have : {x : ctSet A | ∃ s ∈ S, x.val ∈ cylinder s ℓ} =
        ⋃ s ∈ S, Subtype.val ⁻¹' cylinder s ℓ := by
      ext; simp
    rw [this]
    exact isOpen_biUnion fun s _ => (isOpen_cylinder _ s ℓ).preimage continuous_subtypeVal
  · exact (isOpen_cylinder _ s ℓ).preimage continuous_subtypeVal

theorem isOpen_goodOpen (n : ℕ) : IsOpen (goodOpen A n) := by
  have : goodOpen A n = ⋃ m, ⋃ (_ : n ≤ m), ⋃ S : Set (Amb K),
      ⋃ (_ : S.Finite ∧ GoodAt S m), basicSet A S (m + 1) := by
    ext F
    simp only [goodOpen, mem_ofPred_eq, mem_iUnion, exists_prop, and_assoc]
  rw [this]
  exact isOpen_iUnion fun m => isOpen_iUnion fun _ => isOpen_iUnion fun S =>
    isOpen_iUnion fun h => isOpen_basicSet h.1 _

/-- Every open neighbourhood of a point of `X` contains the trace of a cylinder around it. -/
theorem exists_cylinder_subset {W : Set (ctSet A)} (hW : IsOpen W) {x : ctSet A} (hx : x ∈ W) :
    ∃ ℓ, ∀ x' : ctSet A, x'.val ∈ cylinder x.val ℓ → x' ∈ W := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨_, ⟨c, ℓ, rfl⟩, hxc, hcO⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hx hO
  refine ⟨ℓ, fun x' hx' => hcO ?_⟩
  rw [mem_cylinder_iff_eq.1 hxc] at hx'
  exact hx'

/-- If, for every `n`, the sequences `f` and `f'` both take a common value at some level
`m ≥ n` that exceeds all their earlier values, then they have the same `f*`. -/
theorem isStar_of_levels {f f' : ℕ → K} {α : K} (h : IsStar f α)
    (hlev : ∀ n, ∃ m, n ≤ m ∧ f m = f' m ∧ (∀ i < m, f i < f m) ∧ ∀ i < m, f' i < f' m) :
    IsStar f' α := by
  refine ⟨fun i => ?_, fun β hβ => ?_⟩
  · obtain ⟨m, hm, heq, -, h'⟩ := hlev (i + 1)
    exact (h' i (by omega)).trans (heq ▸ h.1 m)
  · obtain ⟨j, hj⟩ := h.2 β hβ
    obtain ⟨m, hm, heq, hf, -⟩ := hlev (j + 1)
    exact ⟨m, hj.trans ((hf j (by omega)).le.trans heq.le)⟩

variable [NoMaxOrder K] [Nonempty K]

/-- Each `G n` is dense. -/
theorem dense_goodOpen (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K) (n : ℕ) :
    Dense (goodOpen A n) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨A₀, hA₀⟩
  obtain ⟨U₀, 𝒱, hU₀, hAU₀, hfin, h𝒱, hbasic⟩ := exists_basic_nhd hU hA₀
  have : Fintype 𝒱 := hfin.fintype
  choose a haA haV using fun V : 𝒱 => (h𝒱 V.val V.property).2
  obtain ⟨a₀, ha₀⟩ := A₀.property.2
  choose L hL using fun V : 𝒱 =>
    exists_cylinder_subset ((h𝒱 V.val V.property).1.inter hU₀) (⟨haV V, hAU₀ (haA V)⟩ :
      a V ∈ V.val ∩ U₀)
  obtain ⟨L₀, hL₀⟩ := exists_cylinder_subset hU₀ (hAU₀ ha₀)
  let m := max n (max L₀ (Finset.univ.sup L)) + 1
  have hnm : n ≤ m := by omega
  have hL₀m : L₀ ≤ m := by omega
  have hLm : ∀ V, L V ≤ m := fun V =>
    (Finset.le_sup (f := L) (Finset.mem_univ V)).trans (by omega)
  let T : Set (ctSet A) := insert a₀ (range a)
  have hTfin : T.Finite := (finite_range a).insert a₀
  have hTU₀ : ∀ t ∈ T, ∀ x' : ctSet A, x'.val ∈ cylinder t.val m → x' ∈ U₀ := by
    rintro t (rfl | ⟨V, rfl⟩) x' hx'
    · exact hL₀ x' (cylinder_anti _ hL₀m hx')
    · exact (hL V x' (cylinder_anti _ (hLm V) hx')).2
  obtain ⟨δ, hδ⟩ := exists_gt_of_finite (s := (fun q : ctSet A × ℕ => (q.1.val q.2).fv) ''
    (T ×ˢ Iio m)) ((hTfin.prod (finite_Iio m)).image _)
  let S : Set (Amb K) :=
    (fun q : ctSet A × ℕ => Function.update q.1.val m ⟨q.2, δ⟩) '' (T ×ˢ Iio m)
  have hSfin : S.Finite := (hTfin.prod (finite_Iio m)).image _
  choose xs hxs hxc using fun s => exists_mem_cylinder hcof hstar s (m + 1)
  let pt : Amb K → ctSet A := fun s => ⟨xs s, hxs s⟩
  have hFfin : (pt '' S).Finite := hSfin.image _
  have h0m : 0 < m := by omega
  let F : VietorisHyperspace (ctSet A) :=
    ⟨pt '' S, hFfin.isClosed, ⟨_, mem_image_of_mem pt (mem_image_of_mem _
      (show (a₀, 0) ∈ T ×ˢ Iio m from ⟨mem_insert _ _, h0m⟩))⟩⟩
  -- points of `F` near `update t m _` are in the length-`m` cylinder around `t`
  have hnear : ∀ t : ctSet A, ∀ k : ℕ,
      (pt (Function.update t.val m ⟨k, δ⟩)).val ∈ cylinder t.val m := by
    intro t k i hi
    change xs _ i = _
    rw [hxc (Function.update t.val m ⟨k, δ⟩) i (by omega), Function.update_of_ne hi.ne]
  refine ⟨F, hbasic F ?_ fun V hV => ?_, n.le_refl.trans hnm |> fun _ => ⟨m, hnm, S, hSfin, ?_, ?_⟩⟩
  · rintro _ ⟨_, ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩, rfl⟩
    exact hTU₀ t ht _ (hnear t k)
  · refine ⟨pt (Function.update (a ⟨V, hV⟩).val m ⟨0, δ⟩), ⟨_, ⟨(a ⟨V, hV⟩, 0),
      ⟨mem_insert_of_mem _ ⟨_, rfl⟩, h0m⟩, rfl⟩, rfl⟩, ?_⟩
    exact (hL ⟨V, hV⟩ _ (cylinder_anti _ (hLm _) (hnear _ 0))).1
  · refine ⟨⟨δ, ?_⟩, ?_⟩
    · rintro _ ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩
      refine ⟨by simp, fun i hi => ?_⟩
      dsimp only
      rw [Function.update_of_ne hi.ne]
      exact hδ _ ⟨(t, i), ⟨ht, hi⟩, rfl⟩
    · rintro _ ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩ k' hk'
      refine ⟨_, ⟨(t, k'), ⟨ht, hk'⟩, rfl⟩, fun i hi => ?_, by simp⟩
      simp only [Function.update_of_ne hi.ne]
  · refine ⟨?_, fun s hs => ⟨pt s, mem_image_of_mem _ hs, hxc s⟩⟩
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨s, hs, hxc s⟩

omit [NoMaxOrder K] [Nonempty K] in
/-- The sets `G n` have empty intersection, provided the `A z` are pairwise disjoint. -/
theorem iInter_goodOpen_eq_empty (hdisj : Pairwise (Disjoint on A)) :
    ⋂ n, goodOpen A n = ∅ := by
  refine eq_empty_of_forall_notMem fun F hF => ?_
  simp only [mem_iInter, goodOpen, mem_ofPred_eq] at hF
  choose m hm S _ hgood hFS using hF
  choose δ hδ using fun n => (hgood n).1
  -- every point of `F` sits at level `m n` with the value `δ n`
  have hlev : ∀ x ∈ F.val, ∀ n, fOf x.val (m n) = δ n ∧ ∀ i < m n, fOf x.val i < δ n := by
    intro x hx n
    obtain ⟨s, hs, hxs⟩ := (hFS n).1 x hx
    have hxs' : ∀ i ≤ m n, x.val i = s i := fun i hi => hxs i (by omega)
    refine ⟨?_, fun i hi => ?_⟩
    · simp only [fOf, hxs' _ le_rfl, (hδ n s hs).1]
    · simp only [fOf, hxs' i hi.le]
      exact (hδ n s hs).2 i hi
  have hsame : ∀ x ∈ F.val, ∀ x' ∈ F.val, ∀ α, IsStar (fOf x.val) α →
      IsStar (fOf x'.val) α := by
    intro x hx x' hx' α hα
    refine isStar_of_levels hα fun n => ⟨m n, hm n, ?_, ?_, ?_⟩
    · rw [(hlev x hx n).1, (hlev x' hx' n).1]
    · intro i hi; rw [(hlev x hx n).1]; exact (hlev x hx n).2 i hi
    · intro i hi; rw [(hlev x' hx' n).1]; exact (hlev x' hx' n).2 i hi
  obtain ⟨x, hx⟩ := F.property.2
  obtain ⟨z, hz, α, hαz, hα⟩ := x.property
  obtain ⟨N, hN⟩ := hz.1
  obtain ⟨s, hs, hxs⟩ := (hFS N).1 x hx
  have hzm : z (m N) < m N := hN _ (hm N)
  obtain ⟨s', hs', -, hs'y⟩ := (hgood N).2 s hs (z (m N)) hzm
  obtain ⟨x', hx', hx's'⟩ := (hFS N).2 s' hs'
  obtain ⟨z', hz', α', hαz', hα'⟩ := x'.property
  have hαα' : α = α' := (hsame x hx x' hx' α hα).unique hα'
  have hzz' : z = z' := by
    by_contra hne
    exact Set.disjoint_left.1 (hdisj hne) hαz (hαα' ▸ hαz')
  subst hzz'
  have hagree : yOf x'.val (m N) = z (m N) := by
    simp only [yOf, hx's' (m N) (by omega), hs'y]
  obtain ⟨k, hk, hkz⟩ := hz'.2 (m N) hagree
  exact absurd (hN k ((hm N).trans hk)) (not_lt.2 hkz)

/-- **Cao–Tomita, Claim 3.3.2.** If the sets `A z` are pairwise disjoint, cofinal, and consist
of elements of the form `γ*`, the Vietoris hyperspace of `X = ctSet A` is not Baire. -/
theorem not_baireSpace_vietoris_ctSet (hdisj : Pairwise (Disjoint on A))
    (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K) :
    ¬ BaireSpace (VietorisHyperspace (ctSet A)) := by
  intro hB
  obtain ⟨x, hx, -⟩ := exists_mem_cylinder hcof hstar (fun _ => ⟨0, Classical.arbitrary K⟩) 0
  have hne : Nonempty (VietorisHyperspace (ctSet A)) :=
    ⟨⟨{⟨x, hx⟩}, isClosed_singleton, singleton_nonempty _⟩⟩
  have hd := dense_iInter_of_isOpen_nat (fun n => isOpen_goodOpen (A := A) n)
    (fun n => dense_goodOpen hcof hstar n)
  rw [iInter_goodOpen_eq_empty hdisj] at hd
  exact not_nonempty_iff_eq_empty.2 rfl (hd.nonempty)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
