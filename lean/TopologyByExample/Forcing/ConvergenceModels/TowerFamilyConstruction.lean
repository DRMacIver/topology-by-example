/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyNodes
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Constructing a tower family from `𝔱 = 𝔠`

Let `M` be a transitive model of ZFC and `𝔱 = 𝔠`, and `κ` a limit ordinal all of whose members are
smaller than `𝔠`. In `M` there are infinite sets attached to the nodes of the binary tree of height
`κ`: at every node an infinite pseudointersection of the halves chosen below it, which is then split
into two halves. The resulting tower family has as many chains as `κ` has subsets in `M`, and it
is a tower family in all transitive models containing `M`.

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerFamily

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- `y` is an infinite set almost included in all values in `P` of the function `r`. -/
private def BelowAt (P r y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega y ∧ ∀ β ∈ dom r, ∀ x ∈ P, ZFSet.pair β x ∈ r → AlmostSubset y x

/-- Operations of `M` on the functions with values in `𝒫(ω)`: an infinite pseudointersection and two
disjoint infinite subsets of it. -/
private structure Operators (M : Set ZFSet.{u}) [TransitiveModel M] (I Φ H K : ZFSet.{u}) :
    Prop where
  memΦ : Φ ∈ M
  memH : H ∈ M
  memK : K ∈ M
  funcΦ : ZFSet.IsFunc I (powersetIn M ZFSet.omega) Φ
  funcH : ZFSet.IsFunc I (powersetIn M ZFSet.omega) H
  funcK : ZFSet.IsFunc I (powersetIn M ZFSet.omega) K
  below : ∀ r ∈ I, (∃ y ∈ powersetIn M ZFSet.omega, BelowAt (powersetIn M ZFSet.omega) r y) →
    BelowAt (powersetIn M ZFSet.omega) r (apply Φ r)
  left : ∀ r ∈ I, IsInfiniteSubOmega (apply Φ r) →
    apply H r ⊆ apply Φ r ∧ IsInfiniteSubOmega (apply H r)
  right : ∀ r ∈ I, IsInfiniteSubOmega (apply Φ r) →
    apply K r ⊆ apply Φ r ∧ IsInfiniteSubOmega (apply K r)
  disjoint : ∀ r ∈ I, IsInfiniteSubOmega (apply Φ r) → ∀ n ∈ apply H r, n ∉ apply K r

private theorem exists_operators {I : ZFSet.{u}} (hI : I ∈ M) : ∃ Φ H K, Operators M I Φ H K := by
  have hω := omega_mem (M := M)
  have hP := powersetIn_mem hω
  have h0 : ∅ ∈ powersetIn M ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem M, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨Φ, hΦ, hΦf, hΦ'⟩ := exists_selector_of_definable (M := M) hI hP
    (P := fun r y ↦ (∃ x ∈ powersetIn M ZFSet.omega, BelowAt (powersetIn M ZFSet.omega) r x) →
      BelowAt (powersetIn M ZFSet.omega) r y)
    (by unfold BelowAt; zfdef [definable1_infiniteSubOmega, definable2_almostSubset]) fun r _ ↦ by
      by_cases h : ∃ x ∈ powersetIn M ZFSet.omega, BelowAt (powersetIn M ZFSet.omega) r x
      · obtain ⟨x, hx, h⟩ := h
        exact ⟨x, hx, fun _ ↦ h⟩
      · exact ⟨∅, h0, fun h' ↦ (h h').elim⟩
  have hv {r : ZFSet.{u}} (hr : r ∈ I) : apply Φ r ∈ powersetIn M ZFSet.omega :=
    apply_mem_codomain hΦf hr
  obtain ⟨H, hH, hHf, hH'⟩ := exists_selector_of_definable (M := M) hI hP
    (P := fun r y ↦ ∀ b ∈ powersetIn M ZFSet.omega, ZFSet.pair r b ∈ Φ → IsInfiniteSubOmega b →
      (y ⊆ b ∧ IsInfiniteSubOmega y) ∧ ∃ z ∈ powersetIn M ZFSet.omega,
        (z ⊆ b ∧ IsInfiniteSubOmega z) ∧ ∀ n ∈ y, n ∉ z)
    (by zfdef [definable1_infiniteSubOmega]) fun r hr ↦ by
      by_cases h : IsInfiniteSubOmega (apply Φ r)
      · obtain ⟨y, hy, z, hz, hyb, hzb, he, hyi, hzi⟩ :=
          exists_disjoint_infinite_split (trans hP (hv hr)) h
        refine ⟨y, (mem_powersetIn hω).mpr ⟨hy, hyi.1⟩, fun b _ hb _ ↦ ?_⟩
        obtain rfl := (pair_mem_iff_eq_apply hΦf hr).mp hb
        exact ⟨⟨hyb, hyi⟩, z, (mem_powersetIn hω).mpr ⟨hz, hzi.1⟩, ⟨hzb, hzi⟩, fun n hn hn' ↦
          ZFSet.notMem_empty n (he ▸ ZFSet.mem_inter.mpr ⟨hn, hn'⟩)⟩
      · refine ⟨∅, h0, fun b _ hb hi ↦ (h ?_).elim⟩
        rwa [← (pair_mem_iff_eq_apply hΦf hr).mp hb]
  obtain ⟨K, hK, hKf, hK'⟩ := exists_selector_of_definable (M := M) hI hP
    (P := fun r z ↦ ∀ b ∈ powersetIn M ZFSet.omega, ZFSet.pair r b ∈ Φ → IsInfiniteSubOmega b →
      ∀ y ∈ powersetIn M ZFSet.omega, ZFSet.pair r y ∈ H →
        (z ⊆ b ∧ IsInfiniteSubOmega z) ∧ ∀ n ∈ y, n ∉ z)
    (by zfdef [definable1_infiniteSubOmega]) fun r hr ↦ by
      by_cases h : IsInfiniteSubOmega (apply Φ r)
      · obtain ⟨-, z, hz, h₁, h₂⟩ := hH' r hr _ (hv hr) ((pair_mem_iff_eq_apply hΦf hr).mpr rfl) h
        refine ⟨z, hz, fun b _ hb _ y _ hy ↦ ?_⟩
        obtain rfl := (pair_mem_iff_eq_apply hΦf hr).mp hb
        obtain rfl := (pair_mem_iff_eq_apply hHf hr).mp hy
        exact ⟨h₁, h₂⟩
      · refine ⟨∅, h0, fun b _ hb hi ↦ (h ?_).elim⟩
        rwa [← (pair_mem_iff_eq_apply hΦf hr).mp hb]
  have hk (r : ZFSet.{u}) (hr : r ∈ I) (hi : IsInfiniteSubOmega (apply Φ r)) :=
    hK' r hr _ (hv hr) ((pair_mem_iff_eq_apply hΦf hr).mpr rfl) hi _ (apply_mem_codomain hHf hr)
      ((pair_mem_iff_eq_apply hHf hr).mpr rfl)
  exact ⟨Φ, H, K, hΦ, hH, hK, hΦf, hHf, hKf, hΦ',
    fun r hr hi ↦ (hH' r hr _ (hv hr) ((pair_mem_iff_eq_apply hΦf hr).mpr rfl) hi).1,
    fun r hr hi ↦ (hk r hr hi).1, fun r hr hi ↦ (hk r hr hi).2⟩

/-- The half chosen by the branch `X` at level `α` after the sequence `r` of earlier halves. -/
private def Step (H K X α r y : ZFSet.{u}) : Prop :=
  α ∈ X ∧ ZFSet.pair r y ∈ H ∨ α ∉ X ∧ ZFSet.pair r y ∈ K

/-- `z` is the sequence of halves along the branch `X`. -/
private def Run (P H K κ X z : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ P z ∧ ∀ α ∈ κ, ∃ y ∈ P, ZFSet.pair α y ∈ z ∧ Step H K X α (restrict z α) y

private theorem restrict_congr {A B f g a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f)
    (hg : ZFSet.IsFunc A B g) (ha : a ⊆ A) (h : ∀ x ∈ a, apply f x = apply g x) :
    restrict f a = restrict g a := by
  have key {f g : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hg : ZFSet.IsFunc A B g)
      (h : ∀ x ∈ a, apply f x = apply g x) : restrict f a ⊆ restrict g a := by
    intro z hz
    obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hz
    refine pair_mem_restrict.mpr ⟨?_, hx⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz, h x hx]
    exact pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ ha hx)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ key hf hg h hx,
    fun hx ↦ key hg hf (fun x hx ↦ (h x hx).symm) hx⟩

/-- A limit height with no shorter tower suffices for the construction. In particular the height
can be the first uncountable ordinal, regardless of the size of the continuum. -/
theorem exists_isTowerFamilyIn_of_no_tower (hκ : κ ∈ M)
    (ho : ZFSet.IsOrdinal κ) (hs : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hc : ∀ γ ∈ κ, ∀ r ∈ M, ¬ IsTowerIn M γ r) :
    ∃ A ∈ M, ∃ B ∈ M, (∀ N : Set ZFSet.{u}, IsTowerFamilyIn N A B) ∧
      HasInjectionIn M (powersetIn M κ) B := by
  classical
  have hω := omega_mem (M := M)
  have hP := powersetIn_mem hω
  let P := powersetIn M ZFSet.omega.{u}
  have hκP := prod_mem hκ hP
  let I := powersetIn M (ZFSet.prod κ P)
  have hI : I ∈ M := powersetIn_mem hκP
  obtain ⟨Φ, H, K, O⟩ := exists_operators hI
  have h0 : ∅ ∈ P :=
    (mem_powersetIn hω).mpr ⟨empty_mem M, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hPκ := powersetIn_mem hκ
  have hIr {z α : ZFSet.{u}} (hz : z ∈ M) (hzf : ZFSet.IsFunc κ P z) (hα : α ∈ κ) :
      restrict z α ∈ I := (mem_powersetIn hκP).mpr
    ⟨restrict_mem hz (trans hκ hα), fun _ h ↦ hzf.1 (mem_restrict.mp h).1⟩
  -- The sequences of halves.
  have hrun (X : ZFSet.{u}) (hX : X ∈ powersetIn M κ) : ∃ z ∈ funsIn M κ P, Run P H K κ X z := by
    have hXM := trans hPκ hX
    have hHM := O.memH
    have hKM := O.memK
    obtain ⟨z, hz, hstep⟩ := exists_ord_seq_of_step (M := M) hκ ho hP h0 (Step := Step H K X)
      (by unfold Step; zfdef) fun α hα r hr hrf _ ↦ by
        have hrI : r ∈ I := (mem_powersetIn hκP).mpr ⟨hr, fun w hw ↦ by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hw)
          exact ZFSet.pair_mem_prod.mpr ⟨ho.mem_trans hx hα, hy⟩⟩
        by_cases hx : α ∈ X
        · exact ⟨_, apply_mem_codomain O.funcH hrI,
            .inl ⟨hx, (pair_mem_iff_eq_apply O.funcH hrI).mpr rfl⟩⟩
        · exact ⟨_, apply_mem_codomain O.funcK hrI,
            .inr ⟨hx, (pair_mem_iff_eq_apply O.funcK hrI).mpr rfl⟩⟩
    have hzf := ((mem_funsIn hκ hP).mp hz).2
    exact ⟨z, hz, hzf, fun α hα ↦ ⟨_, apply_mem_codomain hzf hα,
      pair_apply_mem (isFunction_of_isFunc hzf) ((dom_eq_of_isFunc hzf).symm ▸ hα), hstep α hα⟩⟩
  have hstep {X z : ZFSet.{u}} (h : Run P H K κ X z) (hz : z ∈ M) {α : ZFSet.{u}} (hα : α ∈ κ) :
      apply z α = if α ∈ X then apply H (restrict z α) else apply K (restrict z α) := by
    obtain ⟨y, -, hy, h'⟩ := h.2 α hα
    rw [apply_eq_of_mem (isFunction_of_isFunc h.1) hy]
    have hr := hIr hz h.1 hα
    rcases h' with ⟨hx, h'⟩ | ⟨hx, h'⟩
    · rw [ite_eq_left hx, (pair_mem_iff_eq_apply O.funcH hr).mp h']
    · rw [ite_eq_right hx, (pair_mem_iff_eq_apply O.funcK hr).mp h']
  -- The sequence below a level depends only on the branch below this level.
  have hcoh {X Y z w : ZFSet.{u}} (h : Run P H K κ X z) (hz : z ∈ M) (h' : Run P H K κ Y w)
      (hw : w ∈ M) (α : ZFSet.{u}) : α ∈ κ → (∀ ξ ∈ α, ξ ∈ X ↔ ξ ∈ Y) →
      restrict z α = restrict w α := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα ha
      refine restrict_congr h.1 h'.1 (ho.subset_of_mem hα) fun β hβ ↦ ?_
      have hβκ := ho.mem_trans hβ hα
      rw [hstep h hz hβκ, hstep h' hw hβκ, ih β hβ hβκ fun ξ hξ ↦
        ha ξ ((ho.mem hα).mem_trans hξ hβ)]
      simp only [ha β hβ]
  choose! z hzκ hz using hrun
  have hzM {X : ZFSet.{u}} (hX : X ∈ powersetIn M κ) : z X ∈ M :=
    ((mem_funsIn hκ hP).mp (hzκ X hX)).1
  let b (X α : ZFSet.{u}) := apply Φ (restrict (z X) α)
  have hbr {X α : ZFSet.{u}} (hX : X ∈ powersetIn M κ) (hα : α ∈ κ) : restrict (z X) α ∈ I :=
    hIr (hzM hX) (hz X hX).1 hα
  -- The halves are infinite subsets of the sets at the nodes, and the other half is disjoint.
  have hhalf {X α : ZFSet.{u}} (hX : X ∈ powersetIn M κ) (hα : α ∈ κ)
      (hi : IsInfiniteSubOmega (b X α)) : (apply (z X) α ⊆ b X α ∧
        IsInfiniteSubOmega (apply (z X) α)) ∧ ¬ AlmostSubset (b X α) (apply (z X) α) := by
    have hr := hbr hX hα
    have hl := O.left _ hr hi
    have hr' := O.right _ hr hi
    have hd := O.disjoint _ hr hi
    have key {c d : ZFSet.{u}} (hc : c ⊆ b X α) (hci : IsInfiniteSubOmega c) (hd : ∀ n ∈ c, n ∉ d) :
        ¬ AlmostSubset (b X α) d := by
      rintro ⟨k, hk, h⟩
      obtain ⟨n, hn, hkn⟩ := hci.2 k hk
      exact hd n hn (h n (hc hn) hkn)
    rw [hstep (hz X hX) (hzM hX) hα]
    split_ifs
    · exact ⟨hl, key hr'.1 hr'.2 fun n hn hn' ↦ hd n hn' hn⟩
    · exact ⟨hr', key hl.1 hl.2 hd⟩
  -- At every node there is an infinite pseudointersection, because `𝔱 = 𝔠`.
  have hbelow {X : ZFSet.{u}} (hX : X ∈ powersetIn M κ) (α : ZFSet.{u}) : α ∈ κ →
      IsInfiniteSubOmega (b X α) ∧ ∀ β ∈ α, AlmostSubset (b X α) (apply (z X) β) := by
    have hzf := (hz X hX).1
    have hzF := isFunction_of_isFunc hzf
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hr := hbr hX hα
      have hrf : ZFSet.IsFunc α P (restrict (z X) α) :=
        isFunc_restrict_of_subset hzf (ho.subset_of_mem hα)
      have hv {β : ZFSet.{u}} (hβ : β ∈ α) : apply (restrict (z X) α) β = apply (z X) β :=
        apply_restrict hzF ((dom_eq_of_isFunc hzf).symm ▸ ho.mem_trans hβ hα) hβ
      have hB : BelowAt P (restrict (z X) α) (b X α) := by
        refine O.below _ hr ?_
        by_contra hno
        refine hc α hα _ (trans hI hr) ⟨ho.mem hα, hrf,
          fun β hβ ↦ ?_, fun β hβ γ hγ hβγ ↦ ?_, fun S hS hSi ↦ ?_⟩
        · have hβκ := ho.mem_trans hβ hα
          rw [hv hβ]
          exact (hhalf hX hβκ (ih β hβ hβκ).1).1.2
        · have hβκ := ho.mem_trans hβ hα
          have hγκ := ho.mem_trans hγ hα
          rw [hv hβ, hv hγ]
          obtain ⟨hi, ha⟩ := ih γ hγ hγκ
          obtain ⟨hs, hn⟩ := hhalf hX hγκ hi
          refine ⟨(AlmostSubset.of_subset hs.1).trans (ha β hβγ) hs.2.1, fun h ↦ hn ?_⟩
          exact (ha β hβγ).trans h hi.1
        · by_contra! h
          refine hno ⟨S, hS, hSi, fun β hβ x _ hx ↦ ?_⟩
          rw [dom_eq_of_isFunc hrf] at hβ
          rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hx]
          exact h β hβ
      refine ⟨hB.1, fun β hβ ↦ ?_⟩
      have hd : β ∈ dom (restrict (z X) α) := (dom_eq_of_isFunc hrf).symm ▸ hβ
      rw [← hv hβ]
      exact hB.2 β hd _ (apply_mem_codomain hrf hβ)
        (pair_apply_mem (isFunction_of_isFunc hrf) hd)
  have hnodes : IsNodes κ (powersetIn M κ) b := by
    refine ⟨ho, hs, fun X hX ↦ ((mem_powersetIn hκ).mp hX).2, fun X hX α hα ↦
      (hbelow hX α hα).1, fun X hX Y hY α hα ha ↦ ?_, fun X hX α hα β hβ ↦ ?_,
      fun X hX α hα β hβ h ↦ ?_, fun X hX Y hY γ hγ ha hx hy α hα β hβ hγα hγβ ↦ ?_⟩
    · exact congrArg (apply Φ) (hcoh (hz X hX) (hzM hX) (hz Y hY) (hzM hY) α hα ha)
    · have hβκ := ho.mem_trans hβ hα
      obtain ⟨hi, h⟩ := hbelow hX α hα
      exact (h β hβ).trans (.of_subset (hhalf hX hβκ (hbelow hX β hβκ).1).1.1) hi.1
    · have hβκ := ho.mem_trans hβ hα
      have hi := (hbelow hX β hβκ).1
      exact (hhalf hX hβκ hi).2 (h.trans ((hbelow hX α hα).2 β hβ) hi.1)
    · have hd : AlmostDisjoint (apply (z X) γ) (apply (z Y) γ) := by
        rw [hstep (hz X hX) (hzM hX) hγ, hstep (hz Y hY) (hzM hY) hγ, ite_eq_left hx,
          ite_eq_right hy, ← hcoh (hz X hX) (hzM hX) (hz Y hY) (hzM hY) γ hγ ha]
        exact ⟨_, ZFSet.omega_zero, fun n hn _ ↦
          O.disjoint _ (hbr hX hγ) (hbelow hX γ hγ).1 n hn⟩
      exact hd.mono ((hbelow hX α hα).2 γ hγα) ((hbelow hY β hβ).2 γ hγβ) (hbelow hX α hα).1.1
  -- The sets at the nodes and the branches form sets of the model.
  let InBranch (X a : ZFSet.{u}) : Prop := ∃ z ∈ funsIn M κ P, Run P H K κ X z ∧
    ∃ α ∈ κ, ZFSet.pair (restrict z α) a ∈ Φ
  have hbranch {X a : ZFSet.{u}} (hX : X ∈ powersetIn M κ) :
      InBranch X a ↔ ∃ α ∈ κ, a = b X α := by
    constructor
    · rintro ⟨w, hw, hwr, α, hα, h⟩
      have hwM := ((mem_funsIn hκ hP).mp hw).1
      refine ⟨α, hα, ?_⟩
      rw [hcoh hwr hwM (hz X hX) (hzM hX) α hα fun _ _ ↦ Iff.rfl] at h
      exact (pair_mem_iff_eq_apply O.funcΦ (hbr hX hα)).mp h
    · rintro ⟨α, hα, rfl⟩
      exact ⟨z X, hzκ X hX, hz X hX, α, hα, (pair_mem_iff_eq_apply O.funcΦ (hbr hX hα)).mpr rfl⟩
  have hdef : Definable2 M InBranch := by
    have hF := funsIn_mem hκ hP
    have h₁ := O.memΦ
    have h₂ := O.memH
    have h₃ := O.memK
    unfold InBranch Run Step
    zfdef
  have hbP {X α : ZFSet.{u}} (hX : X ∈ powersetIn M κ) (hα : α ∈ κ) : b X α ∈ P :=
    apply_mem_codomain O.funcΦ (hbr hX hα)
  let A := ZFSet.sep (fun a ↦ ∃ X ∈ powersetIn M κ, InBranch X a) P
  let B := ZFSet.sep (fun C ↦ ∃ X ∈ powersetIn M κ, ∀ a ∈ P, a ∈ C ↔ InBranch X a) (powersetIn M P)
  have hAM : A ∈ M := sep_mem_of_definable (by zfdef [hdef]) hP
  have hBM : B ∈ M := sep_mem_of_definable (by zfdef [hdef]) (powersetIn_mem hP)
  have hA (a : ZFSet.{u}) : a ∈ A ↔ ∃ X ∈ powersetIn M κ, ∃ α ∈ κ, a = b X α := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, X, hX, h⟩
      exact ⟨X, hX, (hbranch hX).mp h⟩
    · rintro ⟨X, hX, α, hα, rfl⟩
      exact ⟨hbP hX hα, X, hX, (hbranch hX).mpr ⟨α, hα, rfl⟩⟩
  have hCB {X C : ZFSet.{u}} (hX : X ∈ powersetIn M κ) (hC : C ∈ powersetIn M P) :
      (∀ a ∈ P, a ∈ C ↔ InBranch X a) ↔ ∀ a, a ∈ C ↔ ∃ α ∈ κ, a = b X α := by
    constructor
    · intro h a
      refine ⟨fun ha ↦ (hbranch hX).mp ((h a (((mem_powersetIn hP).mp hC).2 ha)).mp ha), ?_⟩
      rintro ⟨α, hα, rfl⟩
      exact (h _ (hbP hX hα)).mpr ((hbranch hX).mpr ⟨α, hα, rfl⟩)
    · exact fun h a _ ↦ (h a).trans (hbranch hX).symm
  have hB (C : ZFSet.{u}) : C ∈ B ↔ ∃ X ∈ powersetIn M κ, ∀ a, a ∈ C ↔ ∃ α ∈ κ, a = b X α := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨hC, X, hX, h⟩
      exact ⟨X, hX, (hCB hX hC).mp h⟩
    · rintro ⟨X, hX, h⟩
      have hC : C ∈ powersetIn M P := by
        have he : C = ZFSet.sep (InBranch X) P := by
          ext a
          rw [h, ZFSet.mem_sep, hbranch hX]
          refine ⟨?_, And.right⟩
          rintro ⟨α, hα, rfl⟩
          exact ⟨hbP hX hα, α, hα, rfl⟩
        have hXM := trans hPκ hX
        refine (mem_powersetIn hP).mpr ⟨he ▸ sep_mem_of_definable (by zfdef [hdef]) hP, ?_⟩
        exact fun a ha ↦ (ZFSet.mem_sep.mp (he ▸ ha)).1
      exact ⟨hC, X, hX, (hCB hX hC).mpr h⟩
  refine ⟨A, hAM, B, hBM, fun N ↦ hnodes.isTowerFamilyIn hA hB N, ?_⟩
  refine hasInjectionIn_of_selector hPκ hBM (P := fun X C ↦ ∀ a ∈ P, a ∈ C ↔ InBranch X a)
    (by zfdef [hdef]) (fun X hX ↦ ?_) fun X hX Y hY C hC h h' ↦ ?_
  · have hXM := trans hPκ hX
    have hC : ZFSet.sep (InBranch X) P ∈ powersetIn M P := (mem_powersetIn hP).mpr
      ⟨sep_mem_of_definable (by zfdef [hdef]) hP, fun a ha ↦ (ZFSet.mem_sep.mp ha).1⟩
    have h : ∀ a ∈ P, a ∈ ZFSet.sep (InBranch X) P ↔ InBranch X a := fun a ha ↦ by
      rw [ZFSet.mem_sep, and_iff_right ha]
    exact ⟨_, (hB _).mpr ⟨X, hX, (hCB hX hC).mp h⟩, h⟩
  · have hC' := (ZFSet.mem_sep.mp hC).1
    exact hnodes.branch_injective hX hY ((hCB hX hC').mp h) ((hCB hY hC').mp h')

/-- **Tower families from `𝔱 = 𝔠`.** Suppose that `𝔱 = 𝔠` in `M` and that all members of the limit
ordinal `κ` are smaller than `𝔠`. Then `M` contains a tower family with as many chains as `κ` has
subsets, and it is a tower family in all transitive models containing `M`. -/
theorem exists_isTowerFamilyIn (ht : TowerNumberEqContinuumIn M) (hκ : κ ∈ M)
    (ho : ZFSet.IsOrdinal κ) (hs : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hc : ∀ γ ∈ κ, ¬ HasInjectionIn M (powersetIn M ZFSet.omega) γ) :
    ∃ A ∈ M, ∃ B ∈ M, (∀ N : Set ZFSet.{u}, IsTowerFamilyIn N A B) ∧
      HasInjectionIn M (powersetIn M κ) B := by
  exact exists_isTowerFamilyIn_of_no_tower hκ ho hs fun γ hγ r hr hr' ↦
    hc γ hγ (ht γ (trans hκ hγ) (ho.mem hγ) ⟨r, hr, hr'⟩)

end TopologyByExample.Forcing.TowerFamily
