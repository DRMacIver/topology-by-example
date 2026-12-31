/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Tree
public import TopologyByExample.Forcing.RandomGuess.Switch
import TopologyByExample.Forcing.FilterMiller.Coding

/-!
# Fans of interpreted Miller trees

Let a Miller tree in a submodel `N` have an interpretation of a table of names which avoids the bad
tests in finitely many rows. If Fatou's lemma holds for `N`, then the tree has a splitting node such
that infinitely many immediate successors of this node have stronger trees above them which again
have interpretations avoiding the bad tests in the same places.

For each number `i` we choose a tree which agrees with the given interpretation up to `i`, a
splitting node of this tree, and interpretations above infinitely many successors. The choices form
a quadruple sequence in `N`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {T : TestSystem.{u}}
  {θ N R A W D g p v Z f : ZFSet.{u}}

private theorem bs (h : ∃ a, a ∈ N) (i j k : ℕ) : BDef N (fun ρ ↦ ρ i = snoc (ρ j) (ρ k)) :=
  BDef.isSnoc (.var h _) (.var h _) (.var h _)

private theorem bs' (h : ∃ a, a ∈ N) {u : ZFSet.{u}} (hu : u ∈ N) (i k : ℕ) :
    BDef N (fun ρ ↦ ρ i = snoc u (ρ k)) :=
  BDef.isSnoc (.var h _) (.const hu) (.var h _)

/-- Being an element of an element of a pair. -/
private theorem mem_mem_pair {a b : ZFSet.{u}} : ∃ y ∈ ZFSet.pair a b, a ∈ y ∧ b ∈ y :=
  ⟨{a, b}, ZFSet.mem_pair.mpr (.inr rfl), ZFSet.mem_pair.mpr (.inl rfl),
    ZFSet.mem_pair.mpr (.inr rfl)⟩

private theorem bp (h : ∃ a, a ∈ N) (i j k l : ℕ) : BDef N (fun ρ ↦
    ρ i = ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l)) := by
  have h' : BDef N (fun ρ ↦ ∃ y ∈ ρ i, ∃ x ∈ y, x = ZFSet.pair (ρ j) (ρ k) ∧
      ρ i = ZFSet.pair x (ρ l)) := by bdef h
  refine h'.of_iff fun _ ↦ ⟨?_, fun he ↦ ?_⟩
  · rintro ⟨y, -, x, -, rfl, he⟩
    exact he
  · obtain ⟨y, h1, h2, -⟩ := mem_mem_pair
    exact ⟨y, he ▸ h1, _, h2, rfl, he⟩

private theorem bt (h : ∃ a, a ∈ N) {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : BTerm N s)
    (j k l : ℕ) : BDef N (fun ρ ↦ ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l) ∈ s ρ) :=
  (BDef.bex hs (Q := fun z ρ ↦ z = ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l))
    (bp h 0 (j + 1) (k + 1) (l + 1))).of_iff fun _ ↦
      ⟨fun ⟨_, h1, h2⟩ ↦ h2 ▸ h1, fun h1 ↦ ⟨_, h1, rfl⟩⟩

private theorem bq (h : ∃ a, a ∈ N) {s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : BTerm N s)
    (hr : BTerm N r) (j k l : ℕ) : BDef N (fun ρ ↦
      ZFSet.pair (r ρ) (ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l)) ∈ s ρ) := by
  refine (BDef.bex hs (Q := fun z ρ ↦ ∃ y ∈ z, ∃ x ∈ y,
    x = ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l) ∧ z = ZFSet.pair (r ρ) x)
    (.bex (.var h 0) (.bex (.var h 0) (.and (bp h 0 (j + 3) (k + 3) (l + 3))
      (.isPair (.var h 2) hr.shift.shift.shift (.var h 0)))))).of_iff fun ρ ↦ ⟨?_, fun h1 ↦ ?_⟩
  · rintro ⟨z, h1, y, -, x, -, rfl, rfl⟩
    exact h1
  · obtain ⟨y, h2, -, h3⟩ := mem_mem_pair (a := r ρ) 
      (b := ZFSet.pair (ZFSet.pair (ρ j) (ρ k)) (ρ l))
    exact ⟨_, h1, y, h2, _, h3, rfl, rfl⟩

/-- Functions with small values, by a bounded formula. -/
def ValB (A W f : ZFSet.{u}) : Prop := (∀ z ∈ f, z ∈ W) ∧
  ∀ x ∈ natPairs, ∃ a ∈ A, ZFSet.pair x a ∈ f ∧ ∀ b ∈ A, ZFSet.pair x b ∈ f → b = a

/-- The bounded formula describes functions with small values. -/
theorem valB_iff (hf : f ⊆ ZFSet.prod natPairs A) : ValB A W f ↔ Values A W f := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨⟨hf, fun x hx ↦ ?_⟩, h1⟩
    obtain ⟨a, -, h3, h4⟩ := h2 x hx
    exact ⟨a, h3, fun b hb ↦ h4 b (ZFSet.pair_mem_prod.mp (hf hb)).2 hb⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h2, fun x hx ↦ ⟨apply f x, apply_mem_codomain h1 hx, ?_, fun b _ hb ↦ ?_⟩⟩
    · exact pair_apply_mem (isFunction_of_isFunc h1) ((dom_eq_of_isFunc h1).symm ▸ hx)
    · exact (apply_eq_of_mem (isFunction_of_isFunc h1) hb).symm

/-- The condition `r` below `p` agrees with `g` up to `i`, and `u` is a node above `v`. -/
private def Root (A : ZFSet.{u}) (Q : ForcingPoset V) (g D p v i r u : ZFSet.{u}) : Prop :=
  ZFSet.pair r p ∈ Q.le ∧ (∀ x ∈ v, x ∈ u) ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ A,
    ZFSet.pair (ZFSet.pair e m) a ∈ g ∧ ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-- The condition `C` lies above an immediate successor of `u` with index greater than `l`, and `f`
is an interpretation there. -/
private def Branch (A : ZFSet.{u}) (Q : ForcingPoset V) (W D l r u f C : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, l ∈ j ∧ ZFSet.pair C r ∈ Q.le ∧ (∃ w ∈ C, w = snoc u j ∧
    ∀ t ∈ C, (∀ x ∈ t, x ∈ w) ∨ ∀ x ∈ w, x ∈ t) ∧ ValB A W f ∧ ReadsF A Q f D C

/-- The sequence `h` consists of interpretations above successors of splitting nodes. -/
private def Family (A : ZFSet.{u}) (Q : ForcingPoset V) (B W g D p v h : ZFSet.{u}) : Prop :=
  (∀ x ∈ natPairs, ∃ f ∈ B, ZFSet.pair x f ∈ h ∧ ∀ f' ∈ B, ZFSet.pair x f' ∈ h → f' = f) ∧
  ∀ i ∈ ZFSet.omega, ∃ r ∈ Q.P, ∃ u ∈ r, Root A Q g D p v i r u ∧
    ∀ l ∈ ZFSet.omega, ∃ x ∈ natPairs, x = ZFSet.pair i l ∧ ∃ f ∈ B, ZFSet.pair x f ∈ h ∧
      ∃ C ∈ Q.P, Branch A Q W D l r u f C

/-- A node which is comparable with all nodes of a tree belongs to all stronger trees. -/
theorem mem_of_comparable {r : ZFSet.{u}} (hv : v ∈ p) (hc : ∀ t ∈ p, t ⊆ v ∨ v ⊆ t)
    (hr : (millerPoset V).Le r p) : v ∈ r := by
  obtain ⟨h1, h2, h3⟩ := millerPoset_le_iff.mp hr
  obtain ⟨t, ht, -, hs⟩ := h1.exists_split h1.2.2.1
  exact h1.prefix_mem ht (h2.2.1 hv) ((hs.mono h3).above_trunk h2.2.1 (h3 ht) hv hc)

private theorem exists_root (hr : ReadsF A (millerPoset V) g D p) (hv : v ∈ p)
    (hc : ∀ t ∈ p, t ⊆ v ∨ v ⊆ t) {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) :
    ∃ r ∈ (millerPoset V).P, ∃ u ∈ r, Root A (millerPoset V) g D p v i r u ∧ MillerSplit r u := by
  obtain ⟨r, hrP, h1, h2⟩ := hr i hi
  have hrT := mem_millerP.mp hrP
  obtain ⟨u, hu, hvu, hs⟩ := hrT.exists_split (mem_of_comparable hv hc h1)
  exact ⟨r, hrP, u, hu, ⟨h1, hvu, h2⟩, hs⟩

private theorem exists_family (hA : A ∈ V) (hW : W ∈ V) (hg : g ∈ V) (hp : p ∈ (millerPoset V).P)
    (hD : Table (millerPoset V) natPairs A W D) (hDV : D ∈ V)
    (hr : ReadsF A (millerPoset V) g D p) (hv : v ∈ p) (hc : ∀ t ∈ p, t ⊆ v ∨ v ⊆ t) :
    ∃ h ∈ V, ZFSet.IsFunc natPairs (powersetIn V (ZFSet.prod natPairs A)) h ∧
      Family A (millerPoset V) (powersetIn V (ZFSet.prod natPairs A)) W g D p v h := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := (millerPoset V).P_mem
  have hl := (millerPoset V).le_mem
  have hgr : natPairs ∈ V := prod_mem hω hω
  have hGA := prod_mem hgr hA
  have hB := powersetIn_mem hGA
  have hpV := trans hP hp
  have hvV := trans hpV hv
  have hsn {i j : ℕ} : DefTerm V (fun ρ ↦ snoc (ρ i) (ρ j)) := .snoc (.var i) (.var j)
  obtain ⟨F, hFV, hFf, hFs⟩ := exists_selector_of_definable hω (prod_mem hP hF)
    (P := fun i y ↦ ∃ r ∈ (millerPoset V).P, ∃ u ∈ r, y = ZFSet.pair r u ∧
      Root A (millerPoset V) g D p v i r u ∧
      ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧ ∃ w ∈ r, w = snoc u k)
    (by unfold Root; zfdef [hsn]) fun i hi ↦ by
      obtain ⟨r, hrP, u, hu, h1, h2⟩ := exists_root hr hv hc hi
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hrP, (mem_millerP.mp hrP).2.1 hu⟩, r, hrP, u, hu, rfl, h1,
        fun n hn ↦ ?_⟩
      obtain ⟨k, hk, h3, h4⟩ := h2 n hn
      exact ⟨k, hk, h3, _, h4, rfl⟩
  have hFfn := isFunction_of_isFunc hFf
  have hFm {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) : ZFSet.pair i (apply F i) ∈ F :=
    pair_apply_mem hFfn ((dom_eq_of_isFunc hFf).symm ▸ hi)
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable hgr hB
    (P := fun x f ↦ ∃ i ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, x = ZFSet.pair i l ∧
      ∃ r ∈ (millerPoset V).P, ∃ u ∈ r, ZFSet.pair i (ZFSet.pair r u) ∈ F ∧
        ∃ C ∈ (millerPoset V).P, Branch A (millerPoset V) W D l r u f C)
    (by unfold Branch ValB ReadsF; zfdef [hsn]) fun x hx ↦ by
      obtain ⟨i, hi, l, hl', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨r, hrP, u, hu, he, h1, h2⟩ := hFs i hi
      obtain ⟨j, hj, hlj, w, hw, rfl⟩ := h2 l hl'
      have hrT := mem_millerP.mp hrP
      have hle := millerSubtree_le hrT hw
      obtain ⟨f, hf, h3, h4⟩ := exists_interpretation hA hD hDV hle.mem_left
      have hsub := h3.func.1
      exact ⟨f, (mem_powersetIn hGA).mpr ⟨hf, hsub⟩, i, hi, l, hl', rfl, r, hrP, u, hu,
        he ▸ hFm hi, _, hle.mem_left, j, hj, hlj, hle, ⟨_, ZFSet.mem_sep.mpr ⟨hw, .inl fun _ h ↦ h⟩,
          rfl, fun t ht ↦ (ZFSet.mem_sep.mp ht).2⟩, (valB_iff hsub).mpr h3, h4⟩
  have hhfn := isFunction_of_isFunc hhf
  have hhm {x : ZFSet.{u}} (hx : x ∈ natPairs) : ZFSet.pair x (apply h x) ∈ h :=
    pair_apply_mem hhfn ((dom_eq_of_isFunc hhf).symm ▸ hx)
  refine ⟨h, hh, hhf, fun x hx ↦ ⟨_, apply_mem_codomain hhf hx, hhm hx, fun f _ hf ↦
    (apply_eq_of_mem hhfn hf).symm⟩, fun i hi ↦ ?_⟩
  obtain ⟨r, hrP, u, hu, he, h1, -⟩ := hFs i hi
  refine ⟨r, hrP, u, hu, h1, fun l hl' ↦ ?_⟩
  have hx := ZFSet.pair_mem_prod.mpr ⟨hi, hl'⟩
  refine ⟨_, hx, rfl, _, apply_mem_codomain hhf hx, hhm hx, ?_⟩
  obtain ⟨i', -, l', -, h2, r', -, u', -, h3, h4⟩ := hhs _ hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans (apply_eq_of_mem hFfn h3))
  exact h4

/-- Interpretations which are free from an index on and agree before this index are free. -/
private theorem free_of_agree {C r B : ZFSet.{u}} {c i : ℕ} (hD : Table Q natPairs A W D)
    (hZ : Demand (zfNat c) Z) (hfree : FreeF B g Z) (hci : c ≤ i)
    (hroot : ∀ e ∈ zfNat i, ∀ m ∈ zfNat i, ∃ a ∈ A, ZFSet.pair (ZFSet.pair e m) a ∈ g ∧
      ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D)
    (hCr : Q.Le C r) (hf : Values A W f) (hr : ReadsF A Q f D C)
    (hF : ∀ e < c, ∀ m ≥ i, apply f (ZFSet.pair (zfNat e) (zfNat m)) ∉ B) : FreeF B f Z := by
  intro z hz a ha
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
  obtain ⟨e', hec, rfl⟩ := mem_zfNat_nat_iff.mp (hZ.row _ _ hz)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hfn := isFunction_of_isFunc hf.func
  rcases Nat.lt_or_ge m i with hmi | hmi
  · obtain ⟨b, -, h1, h2⟩ := hroot _ (zfNat_mem_iff.mpr (hec.trans_le hci)) _
      (zfNat_mem_iff.mpr hmi)
    obtain ⟨r', -, h3, h4⟩ := hr _ (zfNat_mem_omega (max e' m + 1))
    obtain ⟨a', -, h5, h6⟩ := h4 _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left e' m))) _
      (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right e' m)))
    obtain rfl := hfn.2 _ _ _ ha h5
    obtain rfl := hD.unique h6 (hD.down (ForcingPoset.Le.trans h3 hCr) h2)
    exact hfree _ hz _ h1
  · exact apply_eq_of_mem hfn ha ▸ hF e' hec m hmi

/-- Fatou's property with a common rate for each row of a family of interpretations. -/
def FatouAtR (T : TestSystem.{u}) (R N : ZFSet.{u}) : Prop :=
  ∀ W, Rated R W → ∀ h ∈ N, ∀ c : ℕ, IsFunction h →
    (∀ i l : ℕ, Values T.A W (apply h (ZFSet.pair (zfNat i) (zfNat l)))) →
    ∃ k : ℕ, ∀ i ≥ k, ∀ j : ℕ, ∃ l ≥ j, ∀ e < c,
      T.Free (apply h (ZFSet.pair (zfNat i) (zfNat l))) e i

/-- In the case of one rate it suffices to check all double sequences. -/
theorem FatouAt.rated (h : FatouAt T N) : FatouAtR T {T.W} N := by
  refine fun W hW g hg c hf hv ↦ h g hg c hf fun i l ↦ ?_
  have h4 := hv i l
  refine ⟨h4.func, fun e m ↦ ?_⟩
  obtain ⟨ρ, hρ, h5⟩ := hW _ (zfNat_mem_omega e)
  obtain rfl := ZFSet.mem_singleton.mp hρ
  exact h5 _ _ (h4.small _ (pair_apply_mem (isFunction_of_isFunc h4.func)
    ((dom_eq_of_isFunc h4.func).symm ▸ ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)))

/-- **Fans.** Above some node there are infinitely many immediate successors with stronger trees and
interpretations which avoid the bad tests in the given places. -/
theorem exists_successors (hm : Model V θ N) (hQN : Has N (millerPoset V)) (hT : T.Mem N)
    (hF : FatouAtR T R N) (hB : powersetIn V (ZFSet.prod natPairs T.A) ∈ N) {c : ℕ}
    (hW : Rated R W) (hWN : W ∈ N) (hD : Table (millerPoset V) natPairs T.A W D) (hDN : D ∈ N)
    (hgN : g ∈ N) (hZ : Demand (zfNat c) Z)
    (hp : p ∈ (millerPoset V).P) (hpN : p ∈ N) (hr : ReadsF T.A (millerPoset V) g D p)
    (hfree : FreeF T.bad g Z) (hv : v ∈ p) (hc : ∀ t ∈ p, t ⊆ v ∨ v ⊆ t) :
    ∃ u ∈ finSeqs ZFSet.omega, v ⊆ u ∧ ∀ n : ℕ, ∃ j : ℕ, n < j ∧ ∃ C ∈ N, ∃ f ∈ N,
      (millerPoset V).Le C p ∧ snoc u (zfNat j) ∈ C ∧
      (∀ t ∈ C, t ⊆ snoc u (zfNat j) ∨ snoc u (zfNat j) ⊆ t) ∧ Values T.A W f ∧
      ReadsF T.A (millerPoset V) f D C ∧ FreeF T.bad f Z := by
  have hωN := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hA := hT.A
  have hP := hQN.carrier
  have hl := hQN.order
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hGA := prod_mem (hm.trans hgr) (hm.trans hA)
  have hωs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne
  -- The nodes of a tree in the submodel belong to the submodel.
  have hvN : v ∈ N := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ((mem_millerP.mp hp).2.1 hv))
    have hs : ZFSet.sep (fun x ↦ (∀ t ∈ p, (∀ y ∈ t, y ∈ x) ∨ ∀ y ∈ x, y ∈ t) ∧
        ∃ y ∈ ZFSet.omega, y = zfNat n ∧ (∀ k ∈ y, ∃ a ∈ ZFSet.omega, ZFSet.pair k a ∈ x) ∧
          ∀ k ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair k a ∈ x → k ∈ y) p ∈ N := by
      have hnN := hωs (zfNat_mem_omega n)
      exact sep_mem_model hm hpN (by bdef hne)
    have hpT := mem_millerP.mp hp
    have hval {x k a : ZFSet.{u}} (hx : x ∈ p) (h : ZFSet.pair k a ∈ x) :
        k ∈ ZFSet.omega ∧ a ∈ ZFSet.omega := by
      have hxF := hpT.2.1 hx
      have hk := mem_dom.mpr ⟨a, h⟩
      refine ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hxF) hk, ?_⟩
      rw [← apply_eq_of_mem (finSeqs_isFunction hxF) h]
      exact finSeqs_apply_mem_omega hxF hk
    have hdom {x : ZFSet.{u}} (hx : x ∈ p) (h1 : ∀ k ∈ zfNat n, ∃ a ∈ ZFSet.omega,
        ZFSet.pair k a ∈ x) (h2 : ∀ k ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair k a ∈ x →
          k ∈ zfNat n) : dom x = zfNat n := ZFSet.ext fun k ↦ by
      constructor
      · intro hk
        obtain ⟨a, ha⟩ := mem_dom.mp hk
        exact h2 k (hval hx ha).1 a (hval hx ha).2 ha
      · intro hk
        obtain ⟨a, -, ha⟩ := h1 k hk
        exact mem_dom.mpr ⟨a, ha⟩
    obtain ⟨x, hx, hxs⟩ := hm.pick hs ⟨v, ZFSet.mem_sep.mpr ⟨hv, hc, _, zfNat_mem_omega n, rfl,
      fun k hk ↦ by
        obtain ⟨a, ha⟩ := mem_dom.mp (hn ▸ hk)
        exact ⟨a, (hval hv ha).2, ha⟩, fun k _ a _ h ↦ hn ▸ mem_dom.mpr ⟨a, h⟩⟩⟩
    obtain ⟨hxp, h1, y, -, rfl, h2, h3⟩ := ZFSet.mem_sep.mp hxs
    have he := (hdom hxp h2 h3).trans hn.symm
    rcases h1 v hv with h | h
    · exact finSeqs_eq_of_subset_dom_eq (hpT.2.1 hv) (hpT.2.1 hxp) h he.symm ▸ hx
    · exact finSeqs_eq_of_subset_dom_eq (hpT.2.1 hxp) (hpT.2.1 hv) h he ▸ hx
  -- A family of interpretations in the submodel.
  obtain ⟨h, hhN, hhB, hh⟩ : ∃ h ∈ N,
    h ⊆ ZFSet.prod natPairs (powersetIn V (ZFSet.prod natPairs T.A)) ∧
      Family T.A (millerPoset V) (powersetIn V (ZFSet.prod natPairs T.A)) W g D p v h := by
    obtain ⟨h₀, h1, h2, h3⟩ := exists_family (hm.trans hA) (hm.trans hWN) (hm.trans hgN) hp hD
      (hm.trans hDN) hr hv hc
    have hU := Model.prod_mem hm hgr hB
    obtain ⟨h, h4, h5, h6⟩ := exists_mem_model hm hU (R := fun h ↦
      (∀ z ∈ h, z ∈ ZFSet.prod natPairs (powersetIn V (ZFSet.prod natPairs T.A))) ∧
      Family T.A (millerPoset V) (powersetIn V (ZFSet.prod natPairs T.A)) W g D p v h)
      (by unfold Family Root Branch ValB ReadsF; bdef hne [bs hne _ _ _,
        bt hne (.const hgN) _ _ _, bt hne (.var hne _) _ _ _,
        bq hne (.const hDN) (.var hne _) _ _ _]) h1 h2.1 ⟨fun _ hz ↦ h2.1 hz, h3⟩
    exact ⟨h, h4, fun _ hz ↦ h5 _ hz, h6⟩
  have hhf : ZFSet.IsFunc natPairs (powersetIn V (ZFSet.prod natPairs T.A)) h := ⟨hhB, fun x hx ↦ by
    obtain ⟨f, -, h1, h2⟩ := hh.1 x hx
    exact ⟨f, h1, fun f' h3 ↦ h2 f' (ZFSet.pair_mem_prod.mp (hhB h3)).2 h3⟩⟩
  have hhfn := isFunction_of_isFunc hhf
  have hval {x f : ZFSet.{u}} (hf : f ∈ powersetIn V (ZFSet.prod natPairs T.A))
      (h1 : ZFSet.pair x f ∈ h) (h2 : ValB T.A W f) : Values T.A W (apply h x) := by
    rw [apply_eq_of_mem hhfn h1]
    exact (valB_iff ((mem_powersetIn hGA).mp hf).2).mp h2
  obtain ⟨k, hk⟩ := hF W hW h hhN c hhfn fun i l ↦ by
    obtain ⟨r, -, u, -, -, h1⟩ := hh.2 _ (zfNat_mem_omega i)
    obtain ⟨x, -, rfl, f, hf, h2, C, -, j, -, -, -, -, h3, -⟩ := h1 _ (zfNat_mem_omega l)
    exact hval hf h2 h3
  let i := max k c
  have hi := zfNat_mem_omega.{u} i
  have hiN := hωs hi
  let Ψ (r u : ZFSet.{u}) : Prop := Root T.A (millerPoset V) g D p v (zfNat i) r u ∧
    ∀ l ∈ ZFSet.omega, ∃ x ∈ natPairs, x = ZFSet.pair (zfNat i) l ∧
      ∃ f ∈ powersetIn V (ZFSet.prod natPairs T.A), ZFSet.pair x f ∈ h ∧
        ∃ C ∈ (millerPoset V).P, Branch T.A (millerPoset V) W D l r u f C
  obtain ⟨r, hrN, hr'⟩ := hm.pick (sep_mem_model hm hP (R := fun r ↦ ∃ u ∈ r, Ψ r u) (by
      unfold Ψ Root Branch ValB ReadsF
      bdef hne [bs hne _ _ _,
        bt hne (.const hgN) _ _ _, bt hne (.var hne _) _ _ _,
        bq hne (.const hDN) (.var hne _) _ _ _])) (by
    obtain ⟨r, hrP, u, hu, h1⟩ := hh.2 _ hi
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, u, hu, h1⟩⟩)
  obtain ⟨hrP, hr'⟩ := ZFSet.mem_sep.mp hr'
  obtain ⟨u, huN, hu⟩ := hm.pick (sep_mem_model hm hrN (R := fun u ↦ Ψ r u) (by
      unfold Ψ Root Branch ValB ReadsF
      bdef hne [bs hne _ _ _,
        bt hne (.const hgN) _ _ _, bt hne (.var hne _) _ _ _,
        bq hne (.const hDN) (.var hne _) _ _ _,
        bq hne (.const hDN) (.const hrN) _ _ _])) (by
    obtain ⟨u, hu, h1⟩ := hr'
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, h1⟩⟩)
  obtain ⟨hur, ⟨hrp, hvu, hroot⟩, hu⟩ := ZFSet.mem_sep.mp hu
  refine ⟨u, (mem_millerP.mp hrP).2.1 hur, hvu, fun n ↦ ?_⟩
  obtain ⟨l, hnl, hlf⟩ := hk i (le_max_left _ _) n
  have hlN := hωs (zfNat_mem_omega.{u} l)
  obtain ⟨x, hx, rfl, f, hf, h1, h2⟩ := hu _ (zfNat_mem_omega l)
  obtain rfl : apply h (ZFSet.pair (zfNat i) (zfNat l)) = f := apply_eq_of_mem hhfn h1
  have hxN : ZFSet.pair (zfNat.{u} i) (zfNat l) ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hiN hlN
  have hfN : apply h (ZFSet.pair (zfNat i) (zfNat l)) ∈ N := by
    obtain ⟨f', h3, h4⟩ := hm.pick (hm.section_mem hB hhN hxN) ⟨_, ZFSet.mem_sep.mpr ⟨hf, h1⟩⟩
    exact apply_eq_of_mem hhfn (ZFSet.mem_sep.mp h4).2 ▸ h3
  obtain ⟨C, hCN, hC⟩ := hm.pick (sep_mem_model hm hP (R := fun C ↦ Branch T.A (millerPoset V) W D
    (zfNat l) r u (apply h (ZFSet.pair (zfNat i) (zfNat l))) C) (by
      unfold Branch ValB ReadsF
      bdef hne [bs' hne huN _ _, bt hne (.const hgN) _ _ _, bt hne (.var hne _) _ _ _,
        bq hne (.const hDN) (.var hne _) _ _ _,
        bt hne (.const hfN) _ _ _])) (by
    obtain ⟨C, hCP, h2⟩ := h2
    exact ⟨C, ZFSet.mem_sep.mpr ⟨hCP, h2⟩⟩)
  obtain ⟨-, j, hj, hlj, hCr, ⟨w, hw, rfl, hcomp⟩, h3, h4⟩ := ZFSet.mem_sep.mp hC
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have h5 := hval hf h1 h3
  exact ⟨j, hnl.trans_lt (zfNat_mem_iff.mp hlj), C, hCN, _, hfN, ForcingPoset.Le.trans hCr hrp, hw,
    hcomp, h5, h4, free_of_agree hD hZ hfree (le_max_right k c) hroot hCr h5 h4
      fun e he m hm ↦ hlf e he m hm⟩

end TopologyByExample.Forcing.RandomGuess
