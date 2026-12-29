/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Convergence
import TopologyByExample.Forcing.Model.Run
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# A single subsequence for all possible extensions

Every generic gives a dense set of subsequences in the first auxiliary
model. This dense set belongs to the second auxiliary model in the ground.
A diagonal subsequence meeting all such dense sets works for every generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {K N J σ T a b : ZFSet.{u}}

/-- Each infinite member of `N` can be thinned within `N` to an infinite member of `D`. -/
def DenseThinnings (N D : ZFSet.{u}) : Prop :=
  ∀ a ∈ N, IsInfiniteSubOmega a → ∃ b ∈ N, IsInfiniteSubOmega b ∧ b ⊆ a ∧ b ∈ D

/-- A diagonal pseudointersection for a countable family of dense sets. -/
def Diagonal (N J b : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega b ∧ ∀ D ∈ J, DenseThinnings N D → ∃ a ∈ D, AlmostSubset b a

theorem Diagonal.infinite (h : Diagonal N J b) : IsInfiniteSubOmega b := h.1

theorem exists_diagonal (hN : N ∈ V) (hw : ZFSet.omega ∈ N)
    (hJ : J ∈ V) (hc : IsCountableIn V J) (hNJ : N ∈ J) :
    ∃ b ∈ V, Diagonal N J b := by
  let I := ZFSet.sep IsInfiniteSubOmega N
  have hI : I ∈ V := sep_mem_of_definable (by unfold IsInfiniteSubOmega; zfdef) hN
  have hwI : ZFSet.omega ∈ I := ZFSet.mem_sep.mpr ⟨hw, isInfinite_omega⟩
  obtain ⟨f, hf, hff, r, v, hg, hr, -, hstep, hv⟩ := exists_run_with_graph hI hwI hJ hc hNJ
    (R := fun D a b ↦ b ⊆ a ∧ (DenseThinnings N D → b ∈ D))
    (by unfold DenseThinnings IsInfiniteSubOmega; zfdef) fun D _ a ha ↦ by
      by_cases hd : DenseThinnings N D
      · obtain ⟨ha, hi⟩ := ZFSet.mem_sep.mp ha
        obtain ⟨b, hb, hi, hs, hbD⟩ := hd a ha hi
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, hi⟩, hs, fun _ ↦ hbD⟩
      · exact ⟨a, ha, fun _ h ↦ h, fun h ↦ (hd h).elim⟩
  have he (n) : apply f (zfNat n) = r n :=
    apply_eq_of_mem (isFunction_of_isFunc hff) ((hg _).mpr ⟨n, rfl⟩)
  have hm {n k : ℕ} (h : n ≤ k) : r k ⊆ r n := by
    induction k, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ k _ ih => exact fun _ h ↦ ih ((hstep k).1 h)
  obtain ⟨b, hb, hi, h⟩ := exists_pseudointersection_of_decreasing omega_mem isOrdinal_omega
    isCountableIn_omega hf (forall_mem_omega.mpr fun n ↦ he n ▸ (ZFSet.mem_sep.mp (hr n)).2)
    (forall_mem_omega.mpr fun n l hl ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hl)
      rw [he, he]
      exact .of_subset (hm (zfNat_mem_iff.mp hl).le))
  refine ⟨b, hb, hi, fun D hD hd ↦ ?_⟩
  obtain ⟨n, -, rfl⟩ := hv D hD 0
  exact ⟨_, (hstep n).2 hd, he (n + 1) ▸ h _ (zfNat_mem_omega (n + 1))⟩

/-- Infinite subsequences with a limit in the specified family. -/
@[expose] def GoodAt (a σ T w : ZFSet.{u}) : Prop :=
  (a ⊆ w ∧ ∀ n ∈ w, ∃ l ∈ a, n ∈ l) ∧ ∃ t ∈ T, ConvAt σ a t T w

theorem pure_goodAt : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ GoodAt (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
  ((PureDelta0.subset 0 3).and (.ball 3 (.bex 1 (.mem 1 0)))).and
    (.bex 2 (pure_convAt 2 1 0 3 4))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {C β θ δ : ZFSet.{u}}

/-- Transfer the thinning requirement from an extension to the ground. -/
theorem diagonal_limit (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hJ : Base P C δ J) (hKN : K ∈ N) (hNJ : N ∈ J) (hG : IsGeneric P G)
    (hk : GenFor P K G) (hn' : GenFor P N G) (hj : GenFor P J G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ForcingPoset (M.extend P hG).carrier} (A : Diagram Q)
    (hP : Q.P ∈ genericSubmodel P K G) (hσ : σ ∈ N)
    (hs : Sample (M.extend P hG).carrier A.points A.J (genericSubmodel P K G) σ)
    (hd : Diagonal N J b) : ∃ t ∈ N, t ∈ A.points ∧ Converges σ b t := by
  have hK' := lift_model hK hG hk h1
  have hN' := lift_model hN hG hn' h1
  have hJ' := lift_model hJ hG hj h1
  have hsub := hN'.countable_subset (lifted_mem hN hG hKN) hK'.elem.2.1
  have hsub' := hJ'.countable_subset (lifted_mem hJ hG hNJ) hN'.elem.2.1
  have hp := (A.data hK' hP).pars
  have hT : A.points ∈ genericSubmodel P N G := hsub (A.single.section_mem hK' hp)
  have hr := hsub hp.reals
  have hw := hN'.omega_mem hT
  have hσ' := hN.sub hG hσ
  let D := ZFSet.sep (fun a ↦ GoodAt a σ A.points ZFSet.omega) N
  have hD : D ∈ J := pull_back hn hJ hG hj hNJ hN.model.elem.2.1
    (hJ'.sep (hJ.sub hG hNJ) pure_goodAt [σ, A.points, ZFSet.omega]
      (by simp [hsub' hσ', hsub' hT, hsub' hw]) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset
  have hd' : DenseThinnings N D := by
    intro a ha hi
    have ha' := hN.sub hG ha
    obtain ⟨d, hdV, hdi, hda, t, ht, hc⟩ := A.subsequence (hN'.trans hσ') hs (hN'.trans ha') hi
    obtain ⟨e, heN, _, hea, hei, he⟩ := hN'.witness
      (P := fun e ↦ e ⊆ a ∧ GoodAt e σ A.points ZFSet.omega) hr
      ((PureDelta0.subset 0 4).and pure_goodAt) [σ, A.points, ZFSet.omega, a]
      (by simp [hσ', hT, hw, ha']) (fun _ _ ↦ Iff.rfl)
      ⟨d, (mem_powersetIn omega_mem).mpr ⟨hdV, hdi.1⟩, hda, hdi, t, ht,
        (convAt_iff hs hdi.1).mpr hc⟩
    have he' := pull_back_real hn hN hG hn' heN hei.1
    exact ⟨e, he', hei, hea, ZFSet.mem_sep.mpr ⟨he', hei, he⟩⟩
  obtain ⟨a, ha, hba⟩ := hd.2 D hD hd'
  obtain ⟨ha, hi, hc⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨t, htN, ht, hc⟩ := hN'.witness (P := fun t ↦ ConvAt σ a t A.points ZFSet.omega) hT
    (pure_convAt 1 2 0 3 4) [σ, a, A.points, ZFSet.omega] (by simp [hσ', hN.sub hG ha, hT, hw])
    (fun _ _ ↦ Iff.rfl) hc
  exact ⟨t, pull_back_square hn hN hG hn' htN (A.single.family.subset t ht), ht,
    ((convAt_iff hs hi.1).mp hc).thin hd.1.1 hba⟩

end TopologyByExample.Forcing.PointProduct.Single
