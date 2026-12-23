/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Rows
public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.ConvergenceRows.MeasuredFamilies
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Recoding a partition of Cantor space

Consider a partition of Cantor space into `ℵ₁` closed sets, and a perfect tree in which all of them
are nowhere dense. A point `y` of Cantor space determines a branch of the tree as follows. At a
digit zero of `y` the branch follows a fixed function on the tree. At a digit one it leaves the
first few members of a countable list of pieces. The countable list is chosen to contain all pieces
which contain a branch following the fixed function from some node on.

The pieces pull back to a new partition into closed sets. A sequence which is eventually zero does
not lie in a piece outside the list, and a sequence which is eventually one does not lie in a piece
on the list. So points outside the new pieces are described by the ground model. With the theorem on
families of closed sets in measured extensions this shows that there is no such partition in an
extension by a poset represented by sets of positive measure, if point-countable families of closed
sets omit points in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- The digits of `y` are eventually equal to `c`. -/
@[expose] def Tail (y c : ZFSet.{u}) : Prop := ∃ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, n ⊆ k →
  ZFSet.pair k c ∈ y

/-- Every node extends to a point of the model with constant tail. -/
theorem exists_tail {M : Set ZFSet.{u}} [TransitiveModel M] {τ c : ZFSet.{u}}
    (hτ : τ ∈ rndBinSeqs.{u}) (hc : c ∈ zfNat.{u} 2) :
    ∃ y ∈ M, IsPoint y ∧ τ ⊆ y ∧ Tail y c := by
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have hcM := trans h2 hc
  have hτM := trans (rndBinSeqs_mem (M := M)) hτ
  obtain ⟨n, hn, hf⟩ := node_isFunc hτ
  have hdM : dom τ ∈ M := dom_mem hτM
  let y := ZFSet.sep (fun p ↦ p ∈ τ ∨ ∃ k ∈ ZFSet.omega.{u}, dom τ ⊆ k ∧ p = ZFSet.pair k c)
    (ZFSet.prod ZFSet.omega (zfNat 2))
  have hy : y ∈ M := sep_mem_of_definable (by zfdef) (prod_mem omega_mem h2)
  have hsub : τ ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩
  have hmem {k b : ZFSet.{u}} : ZFSet.pair k b ∈ y ↔
      ZFSet.pair k b ∈ τ ∨ k ∈ ZFSet.omega.{u} ∧ dom τ ⊆ k ∧ b = c := by
    constructor
    · intro h
      refine (ZFSet.mem_sep.mp h).2.imp id fun ⟨k', hk, hd, he⟩ ↦ ?_
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hk, hd, rfl⟩
    · rintro (h | ⟨hk, hd, rfl⟩)
      · exact ZFSet.mem_sep.mpr ⟨hsub h, .inl h⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hc⟩, .inr ⟨k, hk, hd, rfl⟩⟩
  have hirr {k b : ZFSet.{u}} (h : ZFSet.pair k b ∈ τ) (hd : dom τ ⊆ k) : False :=
    ZFSet.mem_irrefl k (hd (mem_dom.mpr ⟨b, h⟩))
  refine ⟨y, hy, ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩, fun p hp ↦ ZFSet.mem_sep.mpr ⟨hsub hp, .inl hp⟩,
    dom τ, hn ▸ zfNat_mem_omega n, fun k hk hd ↦ hmem.mpr (.inr ⟨hk, hd, rfl⟩)⟩
  by_cases h : k ∈ dom τ
  · obtain ⟨b, hb⟩ := mem_dom.mp h
    exact ⟨b, hmem.mpr (.inl hb), fun b' h' ↦ (hmem.mp h').elim
      (fun h ↦ (isFunction_of_isFunc hf).2 _ _ _ h hb) fun h ↦ (hirr hb h.2.1).elim⟩
  · have hd : dom τ ⊆ k := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      rw [hn] at h ⊢
      exact zfNat_subset_iff.mpr (not_lt.mp fun h' ↦ h ((zfNat_mem_zfNat_iff _ _).mpr h'))
    exact ⟨c, hmem.mpr (.inr ⟨hk, hd, rfl⟩), fun b' h' ↦ (hmem.mp h').elim
      (fun h ↦ (hirr h hd).elim) fun h ↦ h.2.2⟩

/-! ### Branches given by sequences of nodes -/

section Coding

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R T Z U e y : ZFSet.{u}}

/-- The node `s` has left the closed set coded by the row `i`. -/
private def Off (R i s : ZFSet.{u}) : Prop := ∃ v ∈ rndBinSeqs.{u}, v ⊆ s ∧ ZFSet.pair i v ∉ R

/-- The node `v` is a proper extension of the node `u`. -/
private def Ext (u v : ZFSet.{u}) : Prop := u ⊆ v ∧ insert (dom u) (dom u) ⊆ dom v

private theorem Off.mono {i s t : ZFSet.{u}} (h : Off R i s) (hst : s ⊆ t) : Off R i t :=
  let ⟨v, hv, hvs, h⟩ := h
  ⟨v, hv, fun _ hz ↦ hst (hvs hz), h⟩

private theorem Ext.mono {u v w : ZFSet.{u}} (h : Ext u v) (hvw : v ⊆ w) : Ext u w :=
  ⟨fun _ hz ↦ hvw (h.1 hz), fun _ hz ↦ by
    obtain ⟨b, hb⟩ := mem_dom.mp (h.2 hz)
    exact mem_dom.mpr ⟨b, hvw hb⟩⟩

private theorem definable_off (hR : R ∈ N) : Definable2 N (Off R) := by
  have hB := rndBinSeqs_mem (M := N)
  unfold Off
  zfdef

private theorem definable_ext : Definable2 N Ext := by
  unfold Ext
  zfdef

omit [TransitiveModel N] in
private theorem exists_ext (hT : IsSacksTree N T) {u : ZFSet.{u}} (hu : u ∈ T) :
    ∃ v ∈ T, Ext u v := by
  obtain ⟨n, hn, -⟩ := node_isFunc (hT.2.1 hu)
  obtain ⟨v, hv, huv, hd⟩ := exists_long hT hu (n + 1)
  exact ⟨v, hv, huv, hn ▸ hd⟩

/-- A sequence of nodes, each properly extending the previous one, gives a point which lies in the
closed sets which no node of the sequence has left. -/
private theorem exists_limit (hT : IsSacksTree N T) {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega T f)
    (hs : ∀ n : ℕ, Ext (apply f (zfNat n)) (apply f (zfNat (n + 1)))) :
    ∃ y ∈ N, IsPoint y ∧ ∀ i, RowBranch R i y ↔ ∀ n : ℕ, ¬Off R i (apply f (zfNat n)) := by
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have hTM := hT.1
  have hfn (n : ℕ) : apply f (zfNat n) ∈ T := apply_mem_codomain hff (zfNat_mem_omega n)
  have hp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  let y := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ u ∈ T, ZFSet.pair n u ∈ f ∧ p ∈ u)
    (ZFSet.prod ZFSet.omega (zfNat 2))
  have hy : y ∈ N := sep_mem_of_definable (by zfdef) (prod_mem omega_mem h2)
  have hmem (p : ZFSet.{u}) : p ∈ y ↔ ∃ n : ℕ, p ∈ apply f (zfNat n) := by
    constructor
    · intro h
      obtain ⟨-, n, hn, u, -, hnu, hpu⟩ := ZFSet.mem_sep.mp h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hff) hnu).symm ▸ hpu⟩
    · rintro ⟨n, hn⟩
      obtain ⟨k, -, hk⟩ := node_isFunc (hT.2.1 (hfn n))
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hk.1 hn)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha, hb⟩, _, zfNat_mem_omega n, _, hfn n,
          hp n, hn⟩
  have hd (n : ℕ) : zfNat n ⊆ dom (apply f (zfNat n)) := by
    induction n with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      obtain ⟨k, hk, -⟩ := node_isFunc (hT.2.1 (hfn n))
      have h := (hs n).2
      rw [hk] at ih h
      exact fun _ hz ↦ h (zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp ih)) hz)
  have hyp := point_of_chain (fun n ↦ hT.2.1 (hfn n)) (fun n ↦ (hs n).1) hd hmem
  have hsub (n : ℕ) : apply f (zfNat n) ⊆ y := fun p hp ↦ (hmem p).mpr ⟨n, hp⟩
  refine ⟨y, hy, hyp, fun i ↦ ⟨fun h n ⟨v, hv, hvs, hn⟩ ↦ hn (h v hv fun _ hz ↦ hsub n (hvs hz)),
    fun h t ht hty ↦ ?_⟩⟩
  obtain ⟨m, hm, -⟩ := node_isFunc ht
  by_contra hn
  exact h m ⟨t, ht, node_subset (isFunction_of_isFunc hyp) ht hty (hsub m) (hm ▸ hd m), hn⟩

/-- The sequence `g` starts at `u` and follows the function `Z`. -/
private def Follows (T Z u g : ZFSet.{u}) : Prop :=
  ZFSet.pair ∅ u ∈ g ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ T, ∀ b ∈ T, ZFSet.pair n a ∈ g →
    ZFSet.pair (insert n n) b ∈ g → ZFSet.pair a b ∈ Z

/-- The sequence `f` starts at the root, follows `Z` at the zeros of `t` and `U` at the ones. -/
private def Reads (T Z U t f : ZFSet.{u}) : Prop :=
  ZFSet.pair ∅ ∅ ∈ f ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ T, ∀ b ∈ T, ZFSet.pair n a ∈ f →
    ZFSet.pair (insert n n) b ∈ f → (ZFSet.pair n ∅ ∈ t → ZFSet.pair a b ∈ Z) ∧
      (ZFSet.pair n (zfNat 1) ∈ t → ZFSet.pair (ZFSet.pair n a) b ∈ U)

/-- Two sequences which read the same digits agree. -/
private theorem reads_eq (hZ : ZFSet.IsFunc T T Z)
    (hU : ZFSet.IsFunc (ZFSet.prod ZFSet.omega T) T U) {t t' f f' : ZFSet.{u}}
    (hf : ZFSet.IsFunc ZFSet.omega T f) (hf' : ZFSet.IsFunc ZFSet.omega T f')
    (h : Reads T Z U t f) (h' : Reads T Z U t' f') {m : ℕ}
    (ht : ∀ n < m, ZFSet.pair (zfNat n) ∅ ∈ t ∧ ZFSet.pair (zfNat n) ∅ ∈ t' ∨
      ZFSet.pair (zfNat n) (zfNat 1) ∈ t ∧ ZFSet.pair (zfNat n) (zfNat 1) ∈ t') :
    ∀ n ≤ m, apply f (zfNat n) = apply f' (zfNat n) := by
  have hp {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega T f) (n : ℕ) :
      ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f ∧ apply f (zfNat n) ∈ T :=
    ⟨pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n),
      apply_mem_codomain hf (zfNat_mem_omega n)⟩
  intro n
  induction n with
  | zero =>
    exact fun _ ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h.1).trans
      (apply_eq_of_mem (isFunction_of_isFunc hf') h'.1).symm
  | succ n ih =>
    intro hn
    have ih := ih (by omega)
    have h1 := h.2 _ (zfNat_mem_omega n) _ (hp hf n).2 _ (hp hf (n + 1)).2 (hp hf n).1
      (hp hf (n + 1)).1
    have h2 := h'.2 _ (zfNat_mem_omega n) _ (hp hf' n).2 _ (hp hf' (n + 1)).2 (hp hf' n).1
      (hp hf' (n + 1)).1
    rw [← ih] at h2
    rcases ht n (by omega) with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact (isFunction_of_isFunc hZ).2 _ _ _ (h1.1 h3) (h2.1 h4)
    · exact (isFunction_of_isFunc hU).2 _ _ _ (h1.2 h3) (h2.2 h4)

/-- **Recoding a partition.** A partition of Cantor space into closed sets with countable indices,
all nowhere dense in a perfect tree, gives another such partition and a countable ordinal `γ`. A
sequence which is eventually zero lies in a piece with index below `γ`, and a sequence which is
eventually one lies in a piece whose index is not below `γ`. -/
theorem Partitions.exists_recoding (h : Partitions N R T) :
    ∃ γ ∈ aleph1In N, ∃ S ∈ N,
      (∀ y ∈ N, IsPoint y → ∃ i ∈ aleph1In N, RowBranch S i y) ∧
      (∀ y ∈ N, IsPoint y → ∀ i ∈ aleph1In N, ∀ j ∈ aleph1In N, RowBranch S i y →
        RowBranch S j y → i = j) ∧
      (∀ y ∈ N, IsPoint y → ∀ i ∈ aleph1In N, i ∉ γ → Tail y ∅ → ¬RowBranch S i y) ∧
      ∀ y ∈ N, IsPoint y → ∀ i ∈ γ, Tail y (zfNat 1) → ¬RowBranch S i y := by
  have hR := h.mem
  have hTs := h.thin.1
  have hT := hTs.1
  have hB := rndBinSeqs_mem (M := N)
  have hW := aleph1In_mem (M := N)
  have h1N : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have ho := isOrdinal_aleph1In (M := N)
  have hoff := definable_off hR
  have hext := definable_ext (N := N)
  have hG := funsIn_mem (omega_mem (M := N)) hT
  have h0T : ∅ ∈ T := hTs.2.2.1
  have hp {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega T f) (n : ℕ) :
      ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f ∧ apply f (zfNat n) ∈ T :=
    ⟨pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n),
      apply_mem_codomain hf (zfNat_mem_omega n)⟩
  have hthin {i t : ZFSet.{u}} (hi : i ∈ aleph1In N) (ht : t ∈ T) : ∃ s ∈ T, t ⊆ s ∧ Off R i s := by
    obtain ⟨s, hs, hts, hn⟩ := h.thin.2 i hi t ht
    exact ⟨s, hs, hts, s, hTs.2.1 hs, fun _ h ↦ h, hn⟩
  -- the function for the digit zero
  obtain ⟨Z, hZ, hZf, hZe⟩ := exists_selector_of_definable hT hT hext fun u hu ↦ exists_ext hTs hu
  have hZe {a b : ZFSet.{u}} (hab : ZFSet.pair a b ∈ Z) : Ext a b :=
    apply_eq_of_mem (isFunction_of_isFunc hZf) hab ▸ hZe a (ZFSet.pair_mem_prod.mp (hZf.1 hab)).1
  have hfol : Definable2 N (Follows T Z) := by unfold Follows; zfdef
  -- the pieces which contain a branch following this function
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound (N := N) hT
    (hasInjectionIn_trans hT hB omega_mem (hasInjectionIn_of_subset hT hTs.2.1)
      isCountableIn_rndBinSeqs)
    (R := fun u δ ↦ ∃ g ∈ funsIn N ZFSet.omega T, Follows T Z u g ∧ ∀ i ∈ aleph1In N,
      (∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ T, ZFSet.pair n a ∈ g → ¬Off R i a) → i ∈ δ)
    (by zfdef [hfol, hoff]) fun u hu ↦ by
      obtain ⟨g, hg, hgf, hg0, hgs⟩ := exists_sequence_of_definable (M := N) hT hu
        (R := fun _ a b ↦ ZFSet.pair a b ∈ Z) (by zfdef) fun _ _ a ha ↦ by
          obtain ⟨b, hb, -⟩ := hZf.2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (hZf.1 hb)).2, hb⟩
      obtain ⟨y, hy, hyp, hyr⟩ := exists_limit (R := R) hTs hg hgf fun n ↦
        hZe (hgs _ (zfNat_mem_omega n))
      obtain ⟨i₀, hi₀, hiy⟩ := h.cover y hy hyp
      refine ⟨_, isLimitOrdinal_aleph1In.2.2 i₀ hi₀, g, (mem_funsIn omega_mem hT).mpr ⟨hg, hgf⟩,
        ⟨hg0 ▸ (hp hgf 0).1, fun n hn a _ b _ ha hb ↦ ?_⟩, fun i hi hin ↦ ?_⟩
      · have := hgs n hn
        rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) ha,
          apply_eq_of_mem (isFunction_of_isFunc hgf) hb] at this
      · have : RowBranch R i y := (hyr i).mpr fun n ↦ hin _ (zfNat_mem_omega n) _ (hp hgf n).2
          (hp hgf n).1
        exact h.uniq y hy hyp i i₀ this hiy ▸ ZFSet.mem_insert _ _
  let γ := insert α α
  have hγ : γ ∈ aleph1In N := isLimitOrdinal_aleph1In.2.2 α hα
  have hγN : γ ∈ N := trans hW hγ
  have hγW : γ ⊆ aleph1In N := ho.isTransitive _ hγ
  obtain ⟨e, he, hef, hep, -, hes⟩ := CreatureQSet.exists_enumeration hγ (ZFSet.mem_insert α α)
  have hen (n : ℕ) : apply e (zfNat n) ∈ γ := apply_mem_codomain hef (zfNat_mem_omega n)
  -- the function for the digit one
  obtain ⟨U, hU, hUf, hUs⟩ := exists_selector_of_definable (M := N) (prod_mem omega_mem hT) hT
    (P := fun z v ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ T, z = ZFSet.pair n a → Ext a v ∧
      ∀ m ∈ insert n n, ∀ i ∈ γ, ZFSet.pair m i ∈ e → Off R i v) (by zfdef [hext, hoff])
    fun z hz ↦ by
      obtain ⟨n, hn, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have key (k : ℕ) : ∃ v ∈ T, Ext a v ∧ ∀ m < k, Off R (apply e (zfNat m)) v := by
        induction k with
        | zero =>
          obtain ⟨v, hv, hav⟩ := exists_ext hTs ha
          exact ⟨v, hv, hav, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          obtain ⟨v, hv, hav, hk⟩ := ih
          obtain ⟨w, hw, hvw, ho⟩ := hthin (hγW (hen k)) hv
          refine ⟨w, hw, hav.mono hvw, fun m hm ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
          · exact (hk m hm).mono hvw
          · exact ho
      obtain ⟨v, hv, hav, hk⟩ := key (n + 1)
      refine ⟨v, hv, fun n' _ a' _ hz ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
      refine ⟨hav, fun m hm i _ hmi ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hmi)).1
      exact apply_eq_of_mem (isFunction_of_isFunc hef) hmi ▸
        hk m ((zfNat_mem_zfNat_iff m (n + 1)).mp hm)
  have hUs {n : ℕ} {a b : ZFSet.{u}} (hab : ZFSet.pair (ZFSet.pair (zfNat n) a) b ∈ U) :
      Ext a b ∧ ∀ m ≤ n, Off R (apply e (zfNat m)) b := by
    have hz := (ZFSet.pair_mem_prod.mp (hUf.1 hab)).1
    have h := hUs _ hz _ (zfNat_mem_omega n) a (ZFSet.pair_mem_prod.mp hz).2 rfl
    rw [apply_eq_of_mem (isFunction_of_isFunc hUf) hab] at h
    exact ⟨h.1, fun m hm ↦ h.2 _ ((zfNat_mem_zfNat_iff m (n + 1)).mpr (by omega)) _ (hen m)
      (hep m)⟩
  -- the branch given by a point
  have hdig {y : ZFSet.{u}} (hy : IsPoint y) (n : ℕ) :
      ZFSet.pair (zfNat n) ∅ ∈ y ∧ ZFSet.pair (zfNat n) (zfNat 1) ∉ y ∨
        ZFSet.pair (zfNat n) (zfNat 1) ∈ y ∧ ZFSet.pair (zfNat n) ∅ ∉ y := by
    obtain ⟨b, hb, -⟩ := hy.2 _ (zfNat_mem_omega n)
    have hf := (isFunction_of_isFunc hy).2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
      (ZFSet.pair_mem_prod.mp (hy.1 hb)).2)
    have hm := (zfNat_mem_zfNat_iff m 2).mp (ZFSet.pair_mem_prod.mp (hy.1 hb)).2
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · exact .inl ⟨hb, fun h ↦ empty_ne_zfNat_one (hf _ _ _ hb h)⟩
    · exact .inr ⟨hb, fun h ↦ empty_ne_zfNat_one (hf _ _ _ h hb)⟩
  have hbranch {y : ZFSet.{u}} (hy : y ∈ N) (hyp : IsPoint y) :
      ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega T f ∧ Reads T Z U y f := by
    obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (M := N) hT h0T
      (R := fun n a b ↦ (ZFSet.pair n ∅ ∈ y → ZFSet.pair a b ∈ Z) ∧
        (ZFSet.pair n (zfNat 1) ∈ y → ZFSet.pair (ZFSet.pair n a) b ∈ U)) (by zfdef)
        fun n hn a ha ↦ by
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          rcases hdig hyp n with ⟨-, h⟩ | ⟨-, h⟩
          · obtain ⟨b, hb, -⟩ := hZf.2 a ha
            exact ⟨b, (ZFSet.pair_mem_prod.mp (hZf.1 hb)).2, fun _ ↦ hb, fun h' ↦ (h h').elim⟩
          · obtain ⟨b, hb, -⟩ := hUf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩)
            exact ⟨b, (ZFSet.pair_mem_prod.mp (hUf.1 hb)).2, fun h' ↦ (h h').elim, fun _ ↦ hb⟩
    refine ⟨f, hf, hff, ?_, fun n hn a _ b _ ha hb ↦ ?_⟩
    · have := (hp hff 0).1
      rwa [show apply f (zfNat 0) = ∅ from hf0] at this
    have := hfs n hn
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) ha,
      apply_eq_of_mem (isFunction_of_isFunc hff) hb] at this
  have hrd : Definable2 N (Reads T Z U) := by unfold Reads; zfdef
  let S := ZFSet.pairSep (fun i t ↦ ∃ f ∈ funsIn N ZFSet.omega T, Reads T Z U t f ∧
    ∀ n ∈ insert (dom t) (dom t), ∀ a ∈ T, ZFSet.pair n a ∈ f → ¬Off R i a) (aleph1In N)
      rndBinSeqs.{u}
  have hS : S ∈ N := pairSep_mem (by zfdef [hrd, hoff]) hW hB
  have hrow {i y f : ZFSet.{u}} (hi : i ∈ aleph1In N) (hyp : IsPoint y) (hf : f ∈ N)
      (hff : ZFSet.IsFunc ZFSet.omega T f) (hyf : Reads T Z U y f) :
      RowBranch S i y ↔ ∀ n : ℕ, ¬Off R i (apply f (zfNat n)) := by
    constructor
    · intro h n
      obtain ⟨t, ht, hty, hd⟩ := exists_node hyp n
      obtain ⟨_, _, _, _, he, f', hf', hr, hn⟩ := ZFSet.mem_pairSep.mp (h t ht hty)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hff' := ((mem_funsIn omega_mem hT).mp hf').2
      have := reads_eq hZf hUf hff hff' hyf hr (m := n) (fun k hk ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp (hd.symm ▸ (zfNat_mem_zfNat_iff k n).mpr hk)
        rcases hdig hyp k with ⟨h1, -⟩ | ⟨h1, -⟩
        · exact .inl ⟨h1, (isFunction_of_isFunc hyp).2 _ _ _ (hty hb) h1 ▸ hb⟩
        · exact .inr ⟨h1, (isFunction_of_isFunc hyp).2 _ _ _ (hty hb) h1 ▸ hb⟩) n le_rfl
      rw [this]
      exact hn _ (hd ▸ ZFSet.mem_insert _ _) _ (hp hff' n).2 (hp hff' n).1
    · refine fun h t ht hty ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, f,
        (mem_funsIn omega_mem hT).mpr ⟨hf, hff⟩, ⟨hyf.1, fun n hn a ha b hb h1 h2 ↦ ?_⟩,
          fun n _ a _ hna ↦ ?_⟩
      · exact (hyf.2 n hn a ha b hb h1 h2).imp (fun h h' ↦ h (hty h')) fun h h' ↦ h (hty h')
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hna)).1
        exact apply_eq_of_mem (isFunction_of_isFunc hff) hna ▸ h n
  have hstep {y f : ZFSet.{u}} (hff : ZFSet.IsFunc ZFSet.omega T f) (hyf : Reads T Z U y f)
      (n : ℕ) := hyf.2 _ (zfNat_mem_omega n) _ (hp hff n).2 _ (hp hff (n + 1)).2 (hp hff n).1
        (hp hff (n + 1)).1
  have hlim {y : ZFSet.{u}} (hy : y ∈ N) (hyp : IsPoint y) : ∃ x ∈ N, IsPoint x ∧
      ∀ i ∈ aleph1In N, RowBranch S i y ↔ RowBranch R i x := by
    obtain ⟨f, hf, hff, hyf⟩ := hbranch hy hyp
    obtain ⟨x, hx, hxp, hxr⟩ := exists_limit (R := R) hTs hf hff fun n ↦ by
      rcases hdig hyp n with ⟨h, -⟩ | ⟨h, -⟩
      · exact hZe ((hstep hff hyf n).1 h)
      · exact (hUs ((hstep hff hyf n).2 h)).1
    exact ⟨x, hx, hxp, fun i hi ↦ (hrow hi hyp hf hff hyf).trans (hxr i).symm⟩
  refine ⟨γ, hγ, S, hS, fun y hy hyp ↦ ?_, fun y hy hyp i hi j hj h1 h2 ↦ ?_,
    fun y hy hyp i hi hiγ ⟨n₀, hn₀, ht⟩ hiy ↦ ?_, fun y hy hyp i hi ⟨n₀, hn₀, ht⟩ hiy ↦ ?_⟩
  · obtain ⟨x, hx, hxp, hxr⟩ := hlim hy hyp
    obtain ⟨i, hi, hix⟩ := h.cover x hx hxp
    exact ⟨i, hi, (hxr i hi).mpr hix⟩
  · obtain ⟨x, hx, hxp, hxr⟩ := hlim hy hyp
    exact h.uniq x hx hxp i j ((hxr i hi).mp h1) ((hxr j hj).mp h2)
  · obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hn₀
    obtain ⟨f, hf, hff, hyf⟩ := hbranch hy hyp
    have hiy := (hrow hi hyp hf hff hyf).mp hiy
    obtain ⟨δ, hδ, g, hg, hgf, hb⟩ := hαb _ (hp hff n₀).2
    have hg := ((mem_funsIn omega_mem hT).mp hg).2
    have heq (k : ℕ) : apply g (zfNat k) = apply f (zfNat (n₀ + k)) := by
      induction k with
      | zero => exact apply_eq_of_mem (isFunction_of_isFunc hg) hgf.1
      | succ k ih =>
        have h1 := hgf.2 _ (zfNat_mem_omega k) _ (hp hg k).2 _ (hp hg (k + 1)).2 (hp hg k).1
          (hp hg (k + 1)).1
        have h2 := (hstep hff hyf (n₀ + k)).1 (ht _ (zfNat_mem_omega _)
          (zfNat_subset_iff.mpr (by omega)))
        rw [ih] at h1
        exact (isFunction_of_isFunc hZf).2 _ _ _ h1 h2
    refine hiγ (ZFSet.mem_insert_of_mem _ ((ho.mem hα).isTransitive _ hδ (hb i hi
      fun n hn a _ hna ↦ ?_)))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [← apply_eq_of_mem (isFunction_of_isFunc hg) hna, heq]
    exact hiy _
  · obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hn₀
    obtain ⟨f, hf, hff, hyf⟩ := hbranch hy hyp
    obtain ⟨m, rfl⟩ := hes i hi
    refine (hrow (hγW hi) hyp hf hff hyf).mp hiy (max n₀ m + 1) ?_
    exact (hUs ((hstep hff hyf _).2 (ht _ (zfNat_mem_omega _)
      (zfNat_subset_iff.mpr (le_max_left _ _))))).2 m (le_max_right _ _)

end Coding

/-- **No partition in measured extensions.** If point-countable families of closed sets omit points
in `M`, then an extension by a poset represented by sets of positive measure which keeps `ω₁` has no
partition of Cantor space into `ℵ₁` closed sets. -/
theorem Avoiding.not_closedPartitionIn_of_measureRep {M : CTM.{u}} (ha : Avoiding M.carrier)
    {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    ¬ClosedPartitionIn (M.extend P hG).carrier := by
  intro hK
  obtain ⟨R, T, hp⟩ := exists_partitions hK
  obtain ⟨γ, hγ, S, hS, hcov, huniq, hzero, hone⟩ := hp.exists_recoding
  have hMN := subset_genericExtension P hG.one_mem
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  have hX := cantorRealsIn_mem (M := M.carrier)
  have h1M : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  rw [h1] at hγ hcov huniq hzero
  have hγM := trans hW hγ
  have hpt {x} : x ∈ cantorRealsIn M.carrier ↔ x ∈ M.carrier ∧ IsPoint x := mem_cantorRealsIn
  let F := ZFSet.sep (fun z ↦ ∀ i ∈ aleph1In M.carrier, ∀ τ ∈ rndBinSeqs.{u},
      ∀ y ∈ cantorRealsIn M.carrier, z = ZFSet.pair i (ZFSet.pair τ y) →
        (i ∈ γ → Tail y (zfNat 1)) ∧ (i ∉ γ → Tail y ∅))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod rndBinSeqs.{u} (cantorRealsIn M.carrier)))
  have hF : F ∈ M.carrier := sep_mem_of_definable (by unfold Tail; zfdef)
    (prod_mem hW (prod_mem hB hX))
  have hFe : ∀ i ∈ aleph1In M.carrier, ∀ τ ∈ rndBinSeqs.{u}, ∃ y ∈ M.carrier, IsPoint y ∧ τ ⊆ y ∧
      ZFSet.pair i (ZFSet.pair τ y) ∈ F := by
    intro i hi τ hτ
    have hmem {y : ZFSet.{u}} (hy : y ∈ M.carrier) (hyp : IsPoint y)
        (h : (i ∈ γ → Tail y (zfNat 1)) ∧ (i ∉ γ → Tail y ∅)) :
        ZFSet.pair i (ZFSet.pair τ y) ∈ F :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr
        ⟨hτ, hpt.mpr ⟨hy, hyp⟩⟩⟩, fun i' _ τ' _ y' _ he ↦ by
          obtain ⟨hii, he⟩ := ZFSet.pair_inj.mp he
          rw [← hii, ← (ZFSet.pair_inj.mp he).2]
          exact h⟩
    by_cases hiγ : i ∈ γ
    · obtain ⟨y, hy, hyp, hτy, ht⟩ := exists_tail (M := M.carrier) hτ one_mem_zfNat_two
      exact ⟨y, hy, hyp, hτy, hmem hy hyp ⟨fun _ ↦ ht, fun h ↦ (h hiγ).elim⟩⟩
    · obtain ⟨y, hy, hyp, hτy, ht⟩ := exists_tail (M := M.carrier) hτ empty_mem_zfNat_two
      exact ⟨y, hy, hyp, hτy, hmem hy hyp ⟨fun h ↦ (hiγ h).elim, fun _ ↦ ht⟩⟩
  have hb : ∀ y ∈ M.carrier, IsPoint y → ∃ δ ∈ aleph1In M.carrier, ∀ i ∈ aleph1In M.carrier,
      RowBranch S i y → i ∈ δ := by
    intro y hy hyp
    obtain ⟨i₀, hi₀, h⟩ := hcov y (hMN hy) hyp
    exact ⟨_, isLimitOrdinal_aleph1In.2.2 i₀ hi₀, fun i hi hiy ↦
      huniq y (hMN hy) hyp i hi i₀ hi₀ hiy h ▸ ZFSet.mem_insert _ _⟩
  obtain ⟨y, hy, hyp, hyn⟩ := ha.exists_outside m hG hS hF hFe hb fun i hi τ hτ y hy hyp hyF h ↦ by
    have ht := (ZFSet.mem_sep.mp hyF).2 i hi τ hτ y (hpt.mpr ⟨hy, hyp⟩) rfl
    by_cases hiγ : i ∈ γ
    · exact hone y (hMN hy) hyp i hiγ (ht.1 hiγ) h
    · exact hzero y (hMN hy) hyp i hi hiγ (ht.2 hiγ) h
  obtain ⟨i, hi, h⟩ := hcov y (hMN hy) hyp
  exact hyn i hi h

end TopologyByExample.Forcing.PartitionForcing
