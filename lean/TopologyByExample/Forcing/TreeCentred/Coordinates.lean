/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeCentred.Offshoot
public import TopologyByExample.Forcing.TreeCentred.Pairs
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Incomparable coordinates in a limit of Souslin orders

Suppose a forcing order has the property of centred families for a class of
extensions admitting thinning. For a named Souslin order and finitely many
families of nodes tending to the first uncountable ordinal, we can choose a
limit in one of the extensions in which, at an unbounded set of indices, each
coordinate forms an antichain.

Induct on the number of coordinates. Pair the indices using
`SouslinFamily.pairs`, then apply the induction hypothesis to the common
predecessors in all but the last coordinate. Choose one of the two alternatives
by `IsThinning.offshoots`. The same limit works for this subfamily of the
original indices, including for any additional named relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {A B q I J R H : ZFSet.{u}}
  {Nice : CTM.{u} → Prop} {g : ℕ → ZFSet.{u}} {m : ℕ}

local notation "O" => aleph1In M.carrier

private theorem RelationLimits.tree (h : RelationLimits M P q J A B R H)
    (hs : SouslinFamily M P A q I) (hr : R ⊆ ZFSet.prod O O) (hj : J ⊆ I)
    (hu : IsCofinalAleph1In M.carrier J) : IsTreeOrder M.carrier R := by
  classical
  obtain ⟨i, hi, -⟩ := hu _ (omega_subset_aleph1In ZFSet.omega_zero)
  have extend (E : Finset ZFSet.{u}) (he : ∀ x ∈ E, x ∈ O) :
      ∃ T, IsTreeOrder M.carrier T ∧
        ∀ x ∈ E, ∀ y ∈ E, ZFSet.pair x y ∈ R ↔ ZFSet.pair x y ∈ T := by
    obtain ⟨G, hG, hq, hd⟩ := h {i} (by simpa) E he
    obtain ⟨T, -, ht, hv⟩ := hs.tree G hG i (hj hi) (hq i (by simp))
    refine ⟨T, ⟨fun x y h ↦ ?_, fun x y z h1 h2 ↦ ?_, fun x y z h1 h2 hxy ↦ ?_⟩,
      fun x hx y hy ↦ (hd x hx y hy).1.trans (hv x (he _ hx) y (he _ hy)).symm⟩
    · obtain ⟨-, hy, h⟩ := ht.mem h
      exact ⟨h, hy⟩
    · exact ht.trans _ (ht.mem h1).1 _ (ht.mem h1).2.1 _ (ht.mem h2).2.1 h1 h2
    · exact ht.pred _ (ht.mem h1).1 _ (ht.mem h2).1 _ (ht.mem h1).2.1 h1 h2 hxy
  have hxy {x y} (h : ZFSet.pair x y ∈ R) := ZFSet.pair_mem_prod.mp (hr h)
  constructor
  · intro x y hx
    obtain ⟨T, ht, h⟩ := extend {x,y} (by simp [(hxy hx).1, (hxy hx).2])
    exact ht.lt x y ((h x (by simp) y (by simp)).mp hx)
  · intro x y z hx hy
    obtain ⟨T, ht, h⟩ := extend {x,y,z} (by simp [(hxy hx).1, (hxy hx).2, (hxy hy).2])
    exact (h x (by simp) z (by simp)).mpr (ht.trans _ _ _
      ((h x (by simp) y (by simp)).mp hx) ((h y (by simp) z (by simp)).mp hy))
  · intro x y z hx hy hxy'
    obtain ⟨T, ht, h⟩ := extend {x,y,z} (by simp [(hxy hx).1, (hxy hy).1, (hxy hy).2])
    exact (h x (by simp) y (by simp)).mpr (ht.pred _ _ _
      ((h x (by simp) z (by simp)).mp hx) ((h y (by simp) z (by simp)).mp hy) hxy')

/-- A simultaneous limit with an antichain at each of finitely many coordinates. -/
theorem SouslinFamily.incomparable (h : SouslinFamily M P A q I)
    (hp : HasCCC M.carrier P) (hc : HasCentred M Nice P) (hn : IsThinning M Nice)
    (hb : B ∈ M.carrier) (hg : ∀ k < m, Rising M.carrier I (g k)) :
    ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ I ∧ IsCofinalAleph1In N.carrier J ∧
      ∃ R ∈ N.carrier, ∃ H ∈ N.carrier, IsTreeOrder N.carrier R ∧ RelationLimits M P q J A B R H ∧
        ∀ k < m, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → Apart R (apply (g k) i) (apply (g k) j) := by
  classical
  induction m generalizing I q g with
  | zero =>
    obtain ⟨N, hN, J, hJ, hji, hju, hj⟩ := hc q h.cond h.func I h.mem h.sub h.cofinal
    have hmn := hn.subset N hN
    have h1 := hn.aleph1 N hN
    obtain ⟨U, hU, hlim⟩ := exists_genericLimit hmn h.cond h.func hJ (hji.trans h.sub) hj
    obtain ⟨R, hR, H, hH, hr, hd⟩ := hlim.relations hmn hU h.name hb
    have ht := hd.tree h hr hji fun γ hγ ↦ hju γ (h1.symm ▸ hγ)
    refine ⟨N, hN, _, hJ, hji, hju, _, hR, _, hH, ⟨?_, ht.trans, ht.pred⟩, hd, by simp⟩
    exact fun x y hxy ↦ h1.symm ▸ ht.lt x y hxy
  | succ m ih =>
    obtain ⟨r, a, b, w, hr, ha, hb', haf, hbf, hw, he⟩ := h.pairs hp
      (m := m) (g := g) (fun k hk ↦ hg k (by omega))
    obtain ⟨N, hN, J, hJ, hjo, hju, R, hR, H, hH, ht, hd, hw'⟩ :=
      ih (g := w) hr (fun k hk ↦ hw k (by omega))
    have hmn := hn.subset N hN
    have h1 := hn.aleph1 N hN
    have val {e} (hf : ZFSet.IsFunc O I e) {k} (hk : k ≤ m) {i} (hi : i ∈ O) :=
      apply_mem_codomain (hg k (by omega)).func (h.sub (apply_mem_codomain hf hi))
    have split {i} (hi : i ∈ J) {k} (hk : k ≤ m) :
        apply (g m) (apply a i) ∈ apply (g m) (apply b i) ∧
        ZFSet.pair (apply (g m) (apply a i)) (apply (g m) (apply b i)) ∉ R ∧
        i ∈ apply (w k) i ∧ ZFSet.pair (apply (w k) i) (apply (g k) (apply a i)) ∈ R ∧
        ZFSet.pair (apply (w k) i) (apply (g k) (apply b i)) ∈ R := by
      let E : Finset ZFSet := {apply (g m) (apply a i), apply (g m) (apply b i),
        apply (w k) i, apply (g k) (apply a i), apply (g k) (apply b i)}
      have hv := hjo hi
      obtain ⟨G, hG, hq, hh⟩ := hd {i} (by simpa) E (by
        simp [E, val haf le_rfl hv, val hbf le_rfl hv, val haf hk hv, val hbf hk hv,
          apply_mem_codomain (hw k hk).func hv])
      obtain ⟨-, -, hlt, hn, hv⟩ := (he _ hv).2.2 G hG (hq _ (by simp))
      obtain ⟨h1, h2, h3⟩ := hv k hk
      exact ⟨hlt, fun h ↦ hn ((hh _ (by simp [E]) _ (by simp [E])).1.mp h),
        h1, (hh _ (by simp [E]) _ (by simp [E])).1.mpr h2,
        (hh _ (by simp [E]) _ (by simp [E])).1.mpr h3⟩
    have comp {e} (hm : e ∈ M.carrier) (hf : ZFSet.IsFunc O I e) :
        ∃ x ∈ M.carrier, ZFSet.IsFunc O O x ∧ ∀ i ∈ O, apply x i = apply (g m) (apply e i) := by
      have := (hg m (by omega)).mem
      exact exists_selector_of_definable (P := fun i y ↦ y = apply (g m) (apply e i))
        aleph1In_mem aleph1In_mem (by zfdef)
        fun _ hi ↦ ⟨_, val hf le_rfl hi, rfl⟩
    obtain ⟨x, hx, hxf, hx'⟩ := comp ha haf
    obtain ⟨y, hy, -, hy'⟩ := comp hb' hbf
    obtain ⟨N', hN', hnn', L, hL, hlj, hlu, z, hz, hz'⟩ := hn.offshoots hN hR ht hJ
      (h1.symm ▸ hjo) hju (hmn hx) (hmn hy) (by rw [h1]; exact hxf) fun i hi ↦ by
        rw [hx' i (hjo hi), hy' i (hjo hi)]
        obtain ⟨h1, h2, h3⟩ := split hi (k := m) le_rfl
        exact ⟨h1, h2, _, h3⟩
    obtain ⟨e, heq, he'⟩ : ∃ e, (e = a ∨ e = b) ∧
        ∀ i ∈ O, apply z i = apply (g m) (apply e i) := by
      rcases hz with rfl | rfl
      exacts [⟨a, .inl rfl, hx'⟩, ⟨b, .inr rfl, hy'⟩]
    have hem : e ∈ M.carrier := heq.elim (· ▸ ha) (· ▸ hb')
    have hef : ZFSet.IsFunc O I e := heq.elim (· ▸ haf) (· ▸ hbf)
    have henn := hn.subset _ hN' hem
    have h2 := hn.aleph1 _ hN'
    have hlo := hlj.trans hjo
    let K := ZFSet.sep (fun u ↦ ∃ i ∈ L, apply e i = u) I
    have hK : K ∈ N'.carrier := sep_mem_of_definable (by zfdef) (hn.subset _ hN' h.mem)
    refine ⟨N', hN', _, hK, ZFSet.sep_subset, fun γ hγ ↦ ?_, _, hnn' hR, _, hnn' hH,
      ⟨?_, ht.trans, ht.pred⟩, fun F hF E hE ↦ ?_, fun k hk u hu v hv huv ↦ ?_⟩
    · obtain ⟨i, hi, hγi⟩ := hlu _ hγ
      have hi' := hlo hi
      have hv := h.sub (apply_mem_codomain hef hi')
      have hil := he i hi'
      have hie : i ∈ apply e i := heq.elim (· ▸ hil.1) (· ▸ hil.2.1)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hef hi', i, hi, rfl⟩,
        (isOrdinal_aleph1In.mem hv).isTransitive.mem_trans hγi hie⟩
    · rw [h2, ← h1]
      exact ht.lt
    · choose! l hl heq' using fun u hu ↦ (ZFSet.mem_sep.mp (hF u hu)).2
      obtain ⟨G, hG, hrG, hh⟩ := hd (F.image l) (fun i hi ↦ by
        obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hi
        exact hlj (hl u hu)) E hE
      refine ⟨G, hG, fun u hu ↦ ?_, hh⟩
      have h' := (he _ (hlo (hl u hu))).2.2 G hG (hrG _ (Finset.mem_image_of_mem l hu))
      rw [← heq' u hu]
      exact heq.elim (· ▸ h'.1) (· ▸ h'.2.1)
    · obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨-, j, hj, rfl⟩ := ZFSet.mem_sep.mp hv
      have hij : i ≠ j := fun e ↦ huv (e ▸ rfl)
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with hk | rfl
      · have above {i} (hi : i ∈ L) : ZFSet.pair (apply (w k) i) (apply (g k) (apply e i)) ∈ R :=
          have h' := (split (hlj hi) hk.le).2.2.2
          heq.elim (· ▸ h'.1) (· ▸ h'.2)
        exact (hw' k hk i (hlj hi) j (hlj hj) hij).above ht (above hi) (above hj)
      · rw [← he' i (hlo hi), ← he' j (hlo hj)]
        exact hz' _ hi _ hj hij

assert_standard_axioms SouslinFamily.incomparable

end TopologyByExample.Forcing.PnRows
