/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Transfer
public import TopologyByExample.Forcing.CoveredNodes.Internal
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.CoveredNodes.Delta
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Finite covers from the conditions on nodes

In a transitive model, nodes which satisfy the four conditions of `IsLSpaceNodes` have finite covers
for uncountable families of basic open sets. This is the internal form of the argument which shows
that closed sets of the space of the nodes are determined by countably many coordinates.

Let a family of basic open sets be given. A function is *near* if on each finite set it agrees with
points of the space which avoid any given finitely many members of the family. There is a countable
ordinal `e` such that a point of the space is near if this holds for the finite subsets of `e + 1`.
There are only countably many finite functions on `e + 1`, so countably many members of the family
suffice to cover those which are not near. A later member of the family is therefore covered by
finitely many earlier ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S I Y Z W Q e d n k a b c i p q ξ η : ZFSet.{u}}
  {f g : ZFSet.{u} → Prop}

/-! ### Finite sets -/

private theorem exists_fin {s : Set ZFSet.{u}} (hs : s.Finite) (h : ∀ x ∈ s, x ∈ aleph1In V) :
    ∃ a ∈ finSets V, ∀ x, x ∈ a ↔ x ∈ s := by
  obtain ⟨a, ha, h'⟩ := CccPrecaliber.exists_finite_mem (M := V) aleph1In_mem hs.toFinset
    fun x hx ↦ h x (hs.mem_toFinset.mp hx)
  exact ⟨a, ha, fun x ↦ (h' x).trans hs.mem_toFinset⟩

private theorem fin_sub (ha : a ∈ finSets V) {x : ZFSet.{u}} (hx : x ∈ a) : x ∈ aleph1In V :=
  (mem_finSets.mp ha).1 hx

private theorem fin_fin (ha : a ∈ finSets V) : {x | x ∈ a}.Finite := (mem_finSets.mp ha).2

private theorem fin_union (ha : a ∈ finSets V) (hb : b ∈ finSets V) : a ∪ b ∈ finSets V :=
  mem_finSets.mpr ⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fin_sub ha) (fin_sub hb),
    ((fin_fin ha).union (fin_fin hb)).subset fun _ hx ↦ ZFSet.mem_union.mp hx⟩

private theorem fin_empty : ∅ ∈ finSets V :=
  mem_finSets.mpr ⟨fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim,
    Set.finite_empty.subset fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩

/-! ### Points and near functions -/

/-- The point `q` avoids the member of the family with the index `η`. -/
private def Off (V : Set ZFSet.{u}) [TransitiveModel V] (W Y Z q η : ZFSet.{u}) : Prop :=
  ¬ ∀ x ∈ aleph1In V, (ZFSet.pair η x ∈ Y → ZFSet.pair q x ∈ W) ∧
    (ZFSet.pair η x ∈ Z → ZFSet.pair q x ∉ W)

/-- The function `f` agrees on `a` with points which avoid finitely many members with indices
in `I`. -/
private def Near (V : Set ZFSet.{u}) [TransitiveModel V] (W Q Y Z I : ZFSet.{u})
    (f : ZFSet.{u} → Prop) (a : ZFSet.{u}) : Prop :=
  ∀ b ∈ finSets V, b ⊆ I → ∃ q ∈ Q, (∀ x ∈ a, ZFSet.pair q x ∈ W ↔ f x) ∧
    ∀ η ∈ b, Off V W Y Z q η

private theorem Near.congr (h : Near V W Q Y Z I f a) (hfg : ∀ x ∈ a, f x ↔ g x) :
    Near V W Q Y Z I g a := fun b hb hbI ↦
  let ⟨q, hq, h1, h2⟩ := h b hb hbI
  ⟨q, hq, fun x hx ↦ (h1 x hx).trans (hfg x hx), h2⟩

/-- The function `f` belongs to the space of the nodes. -/
private def InSpace (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u})
    (f : ZFSet.{u} → Prop) : Prop :=
  ∀ c ∈ aleph1In V, f c → ∀ a ∈ finSets V, ∃ m ∈ ZFSet.omega, Tr S c m c ∧
    ∀ x ∈ a, x ∈ c → (Tr S c m x ↔ f x)

/-- The sets `W` and `Q` describe the points given by the nodes. -/
private structure IsPoints (V : Set ZFSet.{u}) [TransitiveModel V] (S W Q : ZFSet.{u}) : Prop where
  nodes : S ∈ V
  val : W ∈ V
  pts : Q ∈ V
  mem_val : ∀ m ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
    ZFSet.pair (ZFSet.pair m n) x ∈ W ↔ Point S m n x
  empty_val : ∀ x, ZFSet.pair ∅ x ∉ W
  mem_pts : ∀ q, q ∈ Q ↔ q = ∅ ∨ ∃ m ∈ aleph1In V, ∃ n ∈ ZFSet.omega, q = ZFSet.pair m n ∧
    Tr S m n m

private theorem exists_points (hS : S ∈ V) : ∃ W Q, IsPoints V S W Q := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hOw := prod_mem hO hw
  refine ⟨ZFSet.sep (fun z ↦ ∃ m ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ x ∈ aleph1In V,
      z = ZFSet.pair (ZFSet.pair m n) x ∧ Point S m n x)
        (ZFSet.prod (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V)),
    ZFSet.sep (fun q ↦ q = ∅ ∨ ∃ m ∈ aleph1In V, ∃ n ∈ ZFSet.omega, q = ZFSet.pair m n ∧
      Tr S m n m) (insert ∅ (ZFSet.prod (aleph1In V) ZFSet.omega)), hS,
    sep_mem_of_definable (by unfold Point Tr; zfdef) (prod_mem hOw hO),
    sep_mem_of_definable (by unfold Tr; zfdef) (insert_mem (empty_mem V) hOw),
    fun m hm n hn x hx ↦ ?_, fun x hx ↦ ?_, fun q ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)⟩
  · refine ZFSet.mem_sep.trans ⟨fun ⟨_, m', _, n', _, x', _, he, h⟩ ↦ ?_, fun h ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩, hx⟩, m, hm, n, hn, x, hx, rfl,
        h⟩⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h
  · obtain ⟨-, m, -, n, -, x', -, he, -⟩ := ZFSet.mem_sep.mp hx
    have h := (ZFSet.pair_inj.mp he).1
    exact ZFSet.notMem_empty {m} (h ▸ ZFSet.mem_pair.mpr (.inl rfl))
  · rintro (rfl | ⟨m, hm, n, hn, rfl, -⟩)
    exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩)]

/-- **Compactness.** If for any finitely many members of a family some point with the property `T`
avoids them, then there is a function in the space which on each finite set agrees with such
points. -/
private theorem exists_limit (hS : IsPoints V S W Q)
    (hco : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
      x ∈ e ∨ x = e → Same S d n e k x) (J : ZFSet.{u}) {T : ZFSet.{u} → Prop}
    (h : ∀ b ∈ finSets V, b ⊆ J → ∃ q ∈ Q, T q ∧ ∀ η ∈ b, Off V W Y Z q η) :
    ∃ f, InSpace V S f ∧ ∀ a ∈ finSets V, ∀ b ∈ finSets V, b ⊆ J → ∃ q ∈ Q, T q ∧
      (∀ η ∈ b, Off V W Y Z q η) ∧ ∀ x ∈ a, ZFSet.pair q x ∈ W ↔ f x := by
  let A (b : {b // b ∈ finSets V ∧ b ⊆ J}) : Set ZFSet.{u} :=
    {q | q ∈ Q ∧ T q ∧ ∀ η ∈ b.val, Off V W Y Z q η}
  have hne : Nonempty {b // b ∈ finSets V ∧ b ⊆ J} :=
    ⟨⟨∅, fin_empty, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩
  have hF : (⨅ b, Filter.principal (A b)).NeBot := by
    refine Filter.iInf_neBot_of_directed (fun b b' ↦ ?_) fun b ↦ ?_
    · refine ⟨⟨b.val ∪ b'.val, fin_union b.property.1 b'.property.1, fun x hx ↦
        (ZFSet.mem_union.mp hx).elim (fun h ↦ b.property.2 h) fun h ↦ b'.property.2 h⟩, ?_, ?_⟩
      · exact Filter.principal_mono.mpr fun q ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, fun η hη ↦
          h3 η (ZFSet.mem_union.mpr (.inl hη))⟩
      · exact Filter.principal_mono.mpr fun q ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, fun η hη ↦
          h3 η (ZFSet.mem_union.mpr (.inr hη))⟩
    · obtain ⟨q, h⟩ := h b.val b.property.1 b.property.2
      exact Filter.principal_neBot_iff.mpr ⟨q, h⟩
  let U := Ultrafilter.of (⨅ b, Filter.principal (A b))
  let f (x : ZFSet.{u}) : Prop := ∀ᶠ q in (U : Filter ZFSet.{u}), ZFSet.pair q x ∈ W
  have hAU (b) : ∀ᶠ q in (U : Filter ZFSet.{u}), q ∈ A b :=
    Ultrafilter.of_le _ (Filter.mem_iInf_of_mem b (Filter.mem_principal_self _))
  have key (a) (ha : a ∈ finSets V) (b) (hb : b ∈ finSets V) (hbJ : b ⊆ J) : ∃ q ∈ Q, T q ∧
      (∀ η ∈ b, Off V W Y Z q η) ∧ ∀ x ∈ a, ZFSet.pair q x ∈ W ↔ f x := by
    have h1 : ∀ᶠ q in (U : Filter ZFSet.{u}), ∀ x ∈ {x | x ∈ a}, ZFSet.pair q x ∈ W ↔ f x := by
      refine (Filter.eventually_all_finite (fin_fin ha)).mpr fun x _ ↦ ?_
      by_cases hx : f x
      · exact hx.mono fun q hq ↦ iff_of_true hq hx
      · exact (Ultrafilter.eventually_not.mpr hx).mono fun q hq ↦ iff_of_false hq hx
    obtain ⟨q, h1, h2, h3, h4⟩ := (h1.and (hAU ⟨b, hb, hbJ⟩)).exists
    exact ⟨q, h2, h3, h4, h1⟩
  refine ⟨f, fun c hc hfc a ha ↦ ?_, key⟩
  obtain ⟨s, hs, hsa⟩ := exists_fin (V := V) ((fin_fin ha).insert c) (by
    rintro x (rfl | hx)
    exacts [hc, fin_sub ha hx])
  obtain ⟨q, hq, -, -, hqf⟩ := key s hs ∅ fin_empty fun x hx ↦ (ZFSet.notMem_empty x hx).elim
  have hqc := (hqf c ((hsa c).mpr (.inl rfl))).mpr hfc
  rcases (hS.mem_pts q).mp hq with rfl | ⟨m, hm, n, hn, rfl, hmn⟩
  · exact (hS.empty_val c hqc).elim
  have hP {x} (hx : x ∈ aleph1In V) := hS.mem_val m hm n hn x hx
  obtain ⟨hcS, hcm⟩ := (hP hc).mp hqc
  have hle {x} (hx : x ∈ c) : x ∈ m := by
    rcases hcm with h | rfl
    exacts [mem_aleph1In_trans hm hx h, hx]
  obtain ⟨k, hk, hkc⟩ : ∃ k ∈ ZFSet.omega, ∀ x ∈ aleph1In V, x ∈ c ∨ x = c → Same S m n c k x := by
    rcases hcm with h | rfl
    exacts [hco m hm c h n hn, ⟨n, hn, fun _ _ _ ↦ Iff.rfl⟩]
  refine ⟨k, hk, (hkc c hc (.inr rfl)).mp hcS, fun x hx hxc ↦ ?_⟩
  have hx1 := fin_sub ha hx
  rw [← hqf x ((hsa x).mpr (.inr hx)), hP hx1, Point, and_iff_left (.inl (hle hxc))]
  exact (hkc x hx1 (.inl hxc)).symm

/-! ### Near functions are determined by countably many coordinates -/

/-- The active node with number `n` at `d` is near up to `e`, but no point which avoids the members
of the family with indices in `b` agrees with it on `a` and has the value `i = ∅` at `d`. -/
private def Bad (V : Set ZFSet.{u}) [TransitiveModel V] (S W Q Y Z I i e d n a b : ZFSet.{u}) :
    Prop :=
  Tr S d n d ∧ (∀ c ∈ finSets V, (∀ x ∈ c, x ∈ e ∨ x = e) →
    Near V W Q Y Z I (fun x ↦ ZFSet.pair (ZFSet.pair d n) x ∈ W) c) ∧
      ∀ q ∈ Q, (∀ x ∈ a, x ∈ d → (ZFSet.pair q x ∈ W ↔ ZFSet.pair (ZFSet.pair d n) x ∈ W)) →
        (∀ η ∈ b, Off V W Y Z q η) → ¬ (ZFSet.pair q d ∈ W ↔ i = ∅)

private theorem exists_bad (h : IsLSpaceNodes V (aleph1In V) ZFSet.omega S) (hW : IsPoints V S W Q)
    (hY : Y ∈ V) (hZ : Z ∈ V) (hI : I ∈ V) (he : e ∈ aleph1In V) :
    ∃ b₀ ∈ aleph1In V, ∀ d ∈ aleph1In V, b₀ ∈ d → e ∈ d → ∀ f, InSpace V S f → f d →
      (∀ c ∈ finSets V, (∀ x ∈ c, x ∈ d) → Near V W Q Y Z I f c) → ∀ i, ∀ a ∈ finSets V,
        ∀ b ∈ finSets V, (∀ q ∈ Q, (∀ x ∈ a, x ∈ d → (ZFSet.pair q x ∈ W ↔ f x)) →
          (∀ η ∈ b, Off V W Y Z q η) → ¬ (ZFSet.pair q d ∈ W ↔ i = ∅)) →
            ∃ n ∈ ZFSet.omega, Bad V S W Q Y Z I i e d n a b := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hΦ := finSets_mem (N := V)
  have heV := trans hO he
  obtain ⟨hS, hWV, hQV, hWm, -, -⟩ := id hW
  -- a finite set at which the node `k` is not near, if there is one
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega)
    (B := finSets V) (P := fun k a ↦ (∀ x ∈ a, x ∈ e ∨ x = e) ∧
      (Near V W Q Y Z I (fun x ↦ ZFSet.pair (ZFSet.pair e k) x ∈ W) a → ∀ c ∈ finSets V,
        (∀ x ∈ c, x ∈ e ∨ x = e) →
          Near V W Q Y Z I (fun x ↦ ZFSet.pair (ZFSet.pair e k) x ∈ W) c)) hw hΦ
    (by unfold Near Off; zfdef) fun k _ ↦ by
      by_cases hk : ∀ c ∈ finSets V, (∀ x ∈ c, x ∈ e ∨ x = e) →
          Near V W Q Y Z I (fun x ↦ ZFSet.pair (ZFSet.pair e k) x ∈ W) c
      · exact ⟨∅, fin_empty, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, fun _ ↦ hk⟩
      · push Not at hk
        obtain ⟨c, hc, h1, h2⟩ := hk
        exact ⟨c, hc, h1, fun h ↦ (h2 h).elim⟩
  have hui := isFunction_of_isFunc huf
  have hup {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ZFSet.pair k (apply u k) ∈ u :=
    pair_apply_mem hui ((dom_eq_of_isFunc huf).symm ▸ hk)
  have huΦ {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : apply u k ∈ finSets V :=
    apply_mem_codomain huf hk
  let U := ZFSet.pairSep (fun k x ↦ ∃ a ∈ finSets V, ZFSet.pair k a ∈ u ∧ x ∈ a) ZFSet.omega
    (aleph1In V)
  have hU : U ∈ V := pairSep_mem (by zfdef) hw hO
  have hUm {k x : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ZFSet.pair k x ∈ U ↔ x ∈ apply u k := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨k', _, x', _, he, a, _, ha, hx⟩ ↦ ?_, fun hx ↦
      ⟨k, hk, x, fin_sub (huΦ hk) hx, rfl, _, huΦ hk, hup hk, hx⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [apply_eq_of_mem hui ha]
  obtain ⟨b₀, hb₀, hr⟩ := h.reading e he U hU fun k hk ↦ ⟨_, trans hΦ (huΦ hk),
    (finPart_iff (trans hΦ (huΦ hk))).mpr (huΦ hk), fun x _ hx ↦ (hUm hk).mp hx⟩
  refine ⟨b₀, hb₀, fun d hd hbd hed f hf hfd hn i a ha b hb hno ↦ ?_⟩
  obtain ⟨N, hN, hr⟩ := hr d hd hbd hed a (trans hΦ ha) ((finPart_iff (trans hΦ ha)).mpr ha)
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  have hNf : {k | k ∈ zfNat.{u} N}.Finite := by
    refine ((Set.finite_Iio N).image zfNat).subset fun k hk ↦ ?_
    obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hk
    exact ⟨j, hj, rfl⟩
  have hNω {k : ZFSet.{u}} (hk : k ∈ zfNat N) : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive.mem_trans hk hN
  obtain ⟨s, hs, hsa⟩ := exists_fin (V := V)
    (s := {x | x ∈ a} ∪ ⋃ k ∈ {k | k ∈ zfNat.{u} N}, {x | x ∈ apply u k})
    ((fin_fin ha).union (hNf.biUnion fun k hk ↦ fin_fin (huΦ (hNω hk)))) (by
      rintro x (hx | hx)
      · exact fin_sub ha hx
      · obtain ⟨k, hk, hx⟩ := Set.mem_iUnion₂.mp hx
        exact fin_sub (huΦ (hNω hk)) hx)
  obtain ⟨m, hm, hmd, hmf⟩ := hf d hd hfd s hs
  obtain ⟨j, hj, k, hk, hjd, hjk, hja, hju⟩ := hr m hm hmd
  have hjω := hNω hj
  have hkω := hNω hk
  obtain ⟨hue, hun⟩ := hus k hkω
  have hvd {x} (hx : x ∈ d) : ZFSet.pair (ZFSet.pair d j) x ∈ W ↔ Tr S d j x := by
    rw [hWm d hd j hjω x (mem_aleph1_trans hx hd), Point, and_iff_left (.inl hx)]
  have hve {x} (hx : x ∈ e ∨ x = e) : ZFSet.pair (ZFSet.pair e k) x ∈ W ↔
      ZFSet.pair (ZFSet.pair d j) x ∈ W := by
    have hx1 : x ∈ aleph1In V := by
      rcases hx with hx | rfl
      exacts [mem_aleph1_trans hx he, he]
    have hxd : x ∈ d := by
      rcases hx with hx | rfl
      exacts [mem_aleph1In_trans hd hx hed, hed]
    rw [hvd hxd, hWm e he k hkω x hx1, Point, and_iff_left hx]
    exact (hjk x hx1 hx).symm
  have hfa {x} (hx : x ∈ a) (hxd : x ∈ d) : f x ↔ Tr S d j x :=
    (hmf x ((hsa x).mpr (.inl hx)) hxd).symm.trans (hja x hx hxd)
  refine ⟨j, hjω, hjd, fun c hc hce ↦ (hun ?_ c hc hce).congr fun x hx ↦ hve (hce x hx),
    fun q hq hqa ↦ hno q hq fun x hx hxd ↦ ?_⟩
  · refine (hn _ (huΦ hkω) fun x hx ↦ ?_).congr fun x hx ↦ ?_
    · rcases hue x hx with hx | rfl
      exacts [mem_aleph1In_trans hd hx hed, hed]
    · have hx1 := fin_sub (huΦ hkω) hx
      have hxd : x ∈ d := by
        rcases hue x hx with hx | rfl
        exacts [mem_aleph1In_trans hd hx hed, hed]
      rw [hve (hue x hx), hvd hxd, ← hmf x ((hsa x).mpr (.inr (Set.mem_iUnion₂.mpr ⟨k, hk, hx⟩)))
        hxd]
      exact hju x hx1 ((hUm hkω).mpr hx) (hue x hx)
  · rw [hqa x hx hxd, hvd hxd, hfa hx hxd]

/-- For almost all `d` the value at `d` is free. -/
private theorem exists_free (h : IsLSpaceNodes V (aleph1In V) ZFSet.omega S)
    (hW : IsPoints V S W Q) (hY : Y ∈ V) (hZ : Z ∈ V) (hI : I ∈ V) :
    ∃ b₀ ∈ aleph1In V, ∀ d ∈ aleph1In V, b₀ ∈ d → ∀ f, InSpace V S f → f d →
      (∀ c ∈ finSets V, (∀ x ∈ c, x ∈ d) → Near V W Q Y Z I f c) → ∀ i ∈ zfNat.{u} 2,
        ∀ a ∈ finSets V, ∀ b ∈ finSets V, b ⊆ I → ∃ q ∈ Q, (∀ x ∈ a, x ∈ d →
          (ZFSet.pair q x ∈ W ↔ f x)) ∧ (∀ η ∈ b, Off V W Y Z q η) ∧
            (ZFSet.pair q d ∈ W ↔ i = ∅) := by
  by_contra! hcon
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hΦ := finSets_mem (N := V)
  have ho := isOrdinal_aleph1In (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans (M := V) hw (zfNat_mem_omega 2)
  obtain ⟨hS, hWV, hQV, hWm, -, -⟩ := id hW
  let R (e d i n a : ZFSet.{u}) : Prop := ∃ b ∈ finSets V, b ⊆ I ∧ Bad V S W Q Y Z I i e d n a b
  obtain ⟨t, ht, htf, hts⟩ := exists_selector_of_definable (M := V) (I := aleph1In V)
    (B := aleph1In V) (P := fun e d ↦ e ∈ d ∧ ∃ i ∈ zfNat.{u} 2, ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ finSets V, R e d i n a) hO hO (by unfold R Bad Near Off Tr; zfdef) fun e he ↦ by
    obtain ⟨b₀, hb₀, hb⟩ := exists_bad h hW hY hZ hI he
    obtain ⟨m, hm, hmb, hme⟩ : ∃ m ∈ aleph1In V, (∀ d ∈ aleph1In V, m ∈ d → b₀ ∈ d) ∧
        ∀ d ∈ aleph1In V, m ∈ d → e ∈ d := by
      rcases (ho.mem hb₀).mem_trichotomous (ho.mem he) with h' | rfl | h'
      exacts [⟨e, he, fun d hd ↦ mem_aleph1In_trans hd h', fun _ _ h ↦ h⟩,
        ⟨_, he, fun _ _ h ↦ h, fun _ _ h ↦ h⟩,
        ⟨b₀, hb₀, fun _ _ h ↦ h, fun d hd ↦ mem_aleph1In_trans hd h'⟩]
    obtain ⟨d, hd, hmd, f, hf, hfd, hn, i, hi, a, ha, b, hb', hbI, hno⟩ := hcon m hm
    obtain ⟨n, hn, h'⟩ := hb d hd (hmb d hd hmd) (hme d hd hmd) f hf hfd hn i a ha b hb'
      fun q hq h1 h2 h3 ↦ (hno q hq h1 h2).elim (fun h ↦ h.2 (h3.mp h.1)) fun h ↦ h.1 (h3.mpr h.2)
    exact ⟨d, hd, hme d hd hmd, i, hi, n, hn, a, ha, b, hb', hbI, h'⟩
  have hti := isFunction_of_isFunc htf
  have htp {e : ZFSet.{u}} (he : e ∈ aleph1In V) : ZFSet.pair e (apply t e) ∈ t :=
    pair_apply_mem hti ((dom_eq_of_isFunc htf).symm ▸ he)
  obtain ⟨C, hC, hCc, hCt⟩ := exists_club_closed (M := V) (R := fun γ β ↦ ZFSet.pair γ β ∈ t)
    (by zfdef) fun γ hγ ↦ ⟨_, apply_mem_codomain htf hγ, htp hγ⟩
  have hCO := hCc.1
  have hCd {δ γ : ZFSet.{u}} (hδ : δ ∈ C) (hγ : γ ∈ δ) : apply t γ ∈ δ := by
    obtain ⟨β, hβ, -, β', hβ', h'⟩ := (hCt δ hδ).2 γ hγ
    rw [apply_eq_of_mem hti h']
    exact mem_aleph1In_trans (hCO hδ) hβ' hβ
  -- the values are the same for uncountably many of them
  obtain ⟨i, hi, hJ⟩ := IsCofinalAleph1In.exists_fibre (M := V) (J := C) (C := zfNat 2)
    (K := fun e i ↦ ∃ d ∈ aleph1In V, ZFSet.pair e d ∈ t ∧ ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ finSets V, R e d i n a) (fun γ hγ ↦ hCc.2.1 γ hγ) hC hCO h2
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega 2)))
    (by unfold R Bad Near Off Tr; zfdef) fun e he ↦ by
      obtain ⟨-, i, hi, h'⟩ := hts e (hCO he)
      exact ⟨i, hi, _, apply_mem_codomain htf (hCO he), htp (hCO he), h'⟩
  have hiV := trans (M := V) h2 hi
  let E := ZFSet.sep (fun z ↦ ∃ e ∈ C, ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ finSets V,
    z = ZFSet.pair d (ZFSet.pair n a) ∧ ZFSet.pair e d ∈ t ∧ R e d i n a)
      (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (finSets V)))
  have hE : E ∈ V := sep_mem_of_definable (by unfold R Bad Near Off Tr; zfdef)
    (prod_mem hO (prod_mem hw hΦ))
  have hEm {d n a : ZFSet.{u}} (h' : Tr E d n a) : ∃ e ∈ C, ZFSet.pair e d ∈ t ∧ a ∈ finSets V ∧
      R e d i n a := by
    obtain ⟨-, e, he, d', -, n', -, a', ha, h1, h2, h3⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h5
    rw [h4, h5, h6]
    exact ⟨e, he, h2, ha, h3⟩
  obtain ⟨d, hd, n, hn, a, -, d', hd', n', hn', a', -, h1, h1', hdd, hv, hsame⟩ := h.linked E hE
    (fun d _ n _ a haV h' ↦ by
      obtain ⟨e, -, -, ha, b, -, -, hB⟩ := hEm h'
      exact ⟨(finPart_iff haV).mpr ha, hB.1⟩) (fun b hb ↦ by
      obtain ⟨e, he, hbe⟩ := hJ b hb
      obtain ⟨he, d, hd, hed, n, hn, a, ha, h'⟩ := ZFSet.mem_sep.mp he
      obtain ⟨hed', -⟩ := hts e (hCO he)
      rw [apply_eq_of_mem hti hed] at hed'
      exact ⟨d, hd, n, hn, a, trans (M := V) hΦ ha, mem_aleph1In_trans hd hbe hed',
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩⟩, e, he,
          d, hd, n, hn, a, ha, rfl, hed, h'⟩⟩) i hiV
  obtain ⟨e, he, hed, ha, b, hb, hbI, hB⟩ := hEm h1
  obtain ⟨e', he', hed', -, b', -, -, hB'⟩ := hEm h1'
  obtain rfl := apply_eq_of_mem hti hed
  obtain rfl := apply_eq_of_mem hti hed'
  have hee : e ∈ e' := by
    rcases (ho.mem (hCO he)).mem_trichotomous (ho.mem (hCO he')) with h' | rfl | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ hdd).elim
    · exact (ZFSet.mem_asymm hdd (mem_aleph1In_trans hd (hCd he h') (hts e (hCO he)).1)).elim
  have hde := hCd he' hee
  obtain ⟨c, hc, hca⟩ := exists_fin (V := V) (s := insert (apply t e) {x | x ∈ a ∧ x ∈ apply t e})
    (((fin_fin ha).subset (t := {x | x ∈ a ∧ x ∈ apply t e}) fun _ hx ↦ hx.1).insert _) (by
      rintro x (rfl | hx)
      exacts [hd, fin_sub ha hx.1])
  have hW' {x : ZFSet.{u}} (hx : x ∈ apply t e') : ZFSet.pair (ZFSet.pair (apply t e') n') x ∈ W ↔
      Tr S (apply t e') n' x := by
    rw [hWm _ hd' n' hn' x (mem_aleph1_trans hx hd'), Point, and_iff_left (.inl hx)]
  obtain ⟨q, hq, hqc, hqb⟩ := hB'.2.1 c hc (fun x hx ↦ by
    rcases (hca x).mp hx with rfl | hx
    exacts [.inl hde, .inl (mem_aleph1In_trans (hCO he') hx.2 hde)]) b hb hbI
  beta_reduce at hqc
  refine hB.2.2 q hq (fun x hx hxd ↦ ?_) hqb ?_
  · rw [hqc x ((hca x).mpr (.inr ⟨hx, hxd⟩)), hW' (mem_aleph1In_trans hd' hxd hdd),
      hWm _ hd n hn x (mem_aleph1_trans hxd hd), Point, and_iff_left (.inl hxd)]
    exact hsame x hx hxd
  · rw [hqc _ ((hca _).mpr (.inl rfl)), hW' hdd]
    exact hv

/-- A function is near on a finite set of ordinals if it is near on the finite subsets of `c + 1`
for each member `c` of the set. -/
private theorem near_of_forall (h0 : Near V W Q Y Z I f ∅) (ha : a ∈ finSets V)
    (h : ∀ d ∈ a, ∀ c ∈ finSets V, (∀ x ∈ c, x ∈ d ∨ x = d) → Near V W Q Y Z I f c) :
    Near V W Q Y Z I f a := by
  rcases Set.eq_empty_or_nonempty {x | x ∈ a} with he | hne
  · obtain rfl : a = ∅ := (ZFSet.eq_empty a).mpr fun x hx ↦ Set.notMem_empty x (he.subset hx)
    exact h0
  · obtain ⟨d, hd, hmax⟩ := Set.exists_max_image {x | x ∈ a} ZFSet.rank (fin_fin ha) hne
    have ho := isOrdinal_aleph1In (M := V)
    refine h d hd a ha fun x hx ↦ ?_
    rcases (ho.mem (fin_sub ha hx)).mem_trichotomous (ho.mem (fin_sub ha hd)) with h' | h' | h'
    · exact .inl h'
    · exact .inr h'
    · exact ((hmax x hx).not_gt (ZFSet.rank_lt_of_mem h')).elim

/-- Functions in the space which are near on the finite subsets of `e + 1` are near on all finite
sets, for some countable ordinal `e`. -/
private theorem exists_level (h : IsLSpaceNodes V (aleph1In V) ZFSet.omega S)
    (hW : IsPoints V S W Q) (hY : Y ∈ V) (hZ : Z ∈ V) (hI : I ∈ V) :
    ∃ e ∈ aleph1In V, ∀ f, InSpace V S f → (∀ c ∈ finSets V, (∀ x ∈ c, x ∈ e ∨ x = e) →
      Near V W Q Y Z I f c) → ∀ a ∈ finSets V, Near V W Q Y Z I f a := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨e, he, hfree⟩ := exists_free h hW hY hZ hI
  refine ⟨e, he, fun f hf hfe ↦ ?_⟩
  have h0 := hfe ∅ fin_empty fun x hx ↦ (ZFSet.notMem_empty x hx).elim
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr zero_lt_two
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr one_lt_two
  have h10 : zfNat.{u} 1 ≠ ∅ := fun h ↦ one_ne_zero (zfNat_injective (h : zfNat 1 = zfNat 0))
  suffices H : ∀ d ∈ aleph1In V, ∀ c ∈ finSets V, (∀ x ∈ c, x ∈ d ∨ x = d) →
      Near V W Q Y Z I f c from
    fun a ha ↦ near_of_forall h0 ha fun d hd ↦ H d (fin_sub ha hd)
  intro d
  induction d using ZFSet.inductionOn with
  | h d ih =>
    intro hd a ha had
    rcases (ho.mem hd).mem_trichotomous (ho.mem he) with hde | rfl | hed
    · exact hfe a ha fun x hx ↦ .inl ((had x hx).elim (fun h ↦ mem_aleph1In_trans he h hde)
        fun h ↦ h ▸ hde)
    · exact hfe a ha had
    have hlt (c) (hc : c ∈ finSets V) (hcd : ∀ x ∈ c, x ∈ d) : Near V W Q Y Z I f c :=
      near_of_forall h0 hc fun x hx ↦ ih x (hcd x hx) (fin_sub hc hx)
    intro b hb hbI
    by_cases hfd : f d
    · obtain ⟨q, hq, h1, h2, h3⟩ := hfree d hd hed f hf hfd hlt ∅ h02 a ha b hb hbI
      refine ⟨q, hq, fun x hx ↦ ?_, h2⟩
      rcases had x hx with hxd | rfl
      exacts [h1 x hx hxd, iff_of_true (h3.mpr rfl) hfd]
    · obtain ⟨a', ha', haa⟩ := exists_fin (V := V) (s := {x | x ∈ a ∧ x ∈ d})
        ((fin_fin ha).subset fun _ hx ↦ hx.1) fun x hx ↦ fin_sub ha hx.1
      -- a near function which agrees with `f` below `d`
      obtain ⟨g, hg, hgn⟩ := exists_limit (Y := Y) (Z := Z) hW h.coherent I
        (T := fun q ↦ ∀ x ∈ a', ZFSet.pair q x ∈ W ↔ f x)
        (hlt a' ha' fun x hx ↦ ((haa x).mp hx).2)
      have hgI (c) (hc : c ∈ finSets V) : Near V W Q Y Z I g c := fun b hb hbI ↦
        let ⟨q, hq, _, h2, h3⟩ := hgn c hc b hb hbI
        ⟨q, hq, h3, h2⟩
      have hgf {x} (hx : x ∈ a) (hxd : x ∈ d) : g x ↔ f x := by
        have hx' := (haa x).mpr ⟨hx, hxd⟩
        obtain ⟨q, -, h1, -, h3⟩ := hgn a' ha' ∅ fin_empty fun x hx ↦
          (ZFSet.notMem_empty x hx).elim
        exact (h3 x hx').symm.trans (h1 x hx')
      by_cases hgd : g d
      · obtain ⟨q, hq, h1, h2, h3⟩ := hfree d hd hed g hg hgd (fun c hc _ ↦ hgI c hc) _ h12 a ha b
          hb hbI
        refine ⟨q, hq, fun x hx ↦ ?_, h2⟩
        rcases had x hx with hxd | rfl
        exacts [(h1 x hx hxd).trans (hgf hx hxd), iff_of_false (fun h ↦ h10 (h3.mp h)) hfd]
      · obtain ⟨q, hq, h1, h2⟩ := hgI a ha b hb hbI
        refine ⟨q, hq, fun x hx ↦ (h1 x hx).trans ?_, h2⟩
        rcases had x hx with hxd | rfl
        exacts [hgf hx hxd, iff_of_false hgd hfd]

/-- **Finite covers.** Nodes which satisfy the four conditions for a compact L-space have finite
covers. -/
theorem IsLSpaceNodes.isCoveredNodes (hS : S ∈ V)
    (h : IsLSpaceNodes V (aleph1In V) ZFSet.omega S) :
    IsCoveredNodes V (aleph1In V) ZFSet.omega S := by
  refine ⟨h.coherent, h.active, fun I hI Y hY Z hZ hIO hIu hfin ↦ ?_⟩
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hΦ := finSets_mem (N := V)
  obtain ⟨W, Q, hW⟩ := exists_points hS
  obtain ⟨-, hWV, hQV, hWm, hW0, hQm⟩ := id hW
  obtain ⟨e, he, hlev⟩ := exists_level h hW hY hZ hI
  have heV := trans (M := V) hO he
  have hsV := insert_mem heV heV
  -- countably many members of the family cover the functions which are not near on `e + 1`
  let D := b3FinSubsetsIn V (insert e e)
  have hD : D ∈ V := b3FinSubsetsIn_mem hsV
  have hDc : IsCountableIn V D := b3_hasInjectionIn_finSubsetsIn hsV omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) (isCountableIn_insert heV heV
      (isCountableIn_of_mem_aleph1In he))
  have hDΦ {a : ZFSet.{u}} (ha : a ∈ finSets V) (hae : ∀ x ∈ a, x ∈ e ∨ x = e) : a ∈ D :=
    (mem_b3FinSubsetsIn hsV).mpr ⟨trans (M := V) hΦ ha,
      fun x hx ↦ ZFSet.mem_insert_iff.mpr (hae x hx).symm, ((mem_b3FinSubsetsIn hO).mp ha).2.2⟩
  let Cov (a y b : ZFSet.{u}) : Prop := ∀ q ∈ Q, (∀ x ∈ a, ZFSet.pair q x ∈ W ↔ x ∈ y) →
    ∃ η ∈ b, ¬ Off V W Y Z q η
  obtain ⟨c₀, hc₀, hcov⟩ := exists_countable_bound (N := V) (I := ZFSet.prod D D)
    (R := fun z v ↦ ∀ a ∈ D, ∀ y ∈ D, z = ZFSet.pair a y → (∃ b ∈ finSets V, b ⊆ I ∧ Cov a y b) →
      ∃ b ∈ finSets V, b ⊆ I ∧ (∀ η ∈ b, η ∈ v) ∧ Cov a y b) (prod_mem hD hD)
    (isCountableIn_prod hD hD hDc hDc) (by unfold Cov Off; zfdef) fun z hz ↦ by
      obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      by_cases hc : ∃ b ∈ finSets V, b ⊆ I ∧ Cov a y b
      · obtain ⟨b, hb, hbI, hc⟩ := hc
        obtain ⟨v, hv, hbv⟩ := exists_bound_of_isCountableIn_aleph1 (trans (M := V) hΦ hb)
          (fun x hx ↦ fin_sub hb hx)
          (isCountableIn_of_isFiniteIn (trans (M := V) hΦ hb)
            ((mem_b3FinSubsetsIn hO).mp hb).2.2)
        refine ⟨v, hv, fun a' _ y' _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨b, hb, hbI, hbv, hc⟩
      · refine ⟨e, he, fun a' _ y' _ he h' ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (hc h').elim
  obtain ⟨ξ, hξ, hcξ⟩ := hIu c₀ hc₀
  have hξO := hIO ξ hξ
  let J := ZFSet.sep (· ∈ ξ) I
  -- the member with the index `ξ` is covered by earlier ones
  have key : ∃ b ∈ finSets V, b ⊆ J ∧ ∀ q ∈ Q, ¬ Off V W Y Z q ξ →
      ∃ η ∈ b, ¬ Off V W Y Z q η := by
    by_contra! hno
    obtain ⟨f, hf, hfn⟩ := exists_limit (Y := Y) (Z := Z) hW h.coherent J
      (T := fun q ↦ ¬ Off V W Y Z q ξ) hno
    have hnear := hlev f hf fun a ha hae b hb hbI ↦ by
      by_contra! hq
      let y := ZFSet.sep f a
      have hyΦ : y ∈ finSets V := by
        obtain ⟨y', hy', hyy⟩ := exists_fin (V := V) (s := {x | x ∈ a ∧ f x})
          ((fin_fin ha).subset fun _ hx ↦ hx.1) fun x hx ↦ fin_sub ha hx.1
        obtain rfl : y = y' := ZFSet.ext fun x ↦ ZFSet.mem_sep.trans (hyy x).symm
        exact hy'
      have haD := hDΦ ha hae
      have hyD := hDΦ hyΦ fun x hx ↦ hae x (ZFSet.mem_sep.mp hx).1
      obtain ⟨v, hv, h'⟩ := hcov _ (ZFSet.pair_mem_prod.mpr ⟨haD, hyD⟩)
      have hfy {x} (hx : x ∈ a) : x ∈ y ↔ f x := ZFSet.mem_sep.trans (and_iff_right hx)
      obtain ⟨b', hb', hbI', hbv, hc⟩ := h' a haD y hyD rfl ⟨b, hb, hbI, fun q hqQ hqa ↦
        hq q hqQ fun x hx ↦ (hqa x hx).trans (hfy hx)⟩
      obtain ⟨q, hqQ, -, h1, h2⟩ := hfn a ha b' hb' fun η hη ↦ ZFSet.mem_sep.mpr ⟨hbI' hη,
        mem_aleph1In_trans hξO (mem_aleph1In_trans hc₀ (hbv η hη) hv) hcξ⟩
      obtain ⟨η, hη, h3⟩ := hc q hqQ fun x hx ↦ (h2 x hx).trans (hfy hx).symm
      exact h3 (h1 η hη)
    obtain ⟨c, hc, hcf, hcY⟩ := hfin ξ hξ
    have hcΦ := (finPart_iff hc).mp hcf
    obtain ⟨b, hb, hbξ⟩ := exists_fin (V := V) (Set.finite_singleton ξ) fun x hx ↦ hx ▸ hξO
    obtain ⟨q, hq, h1, h2⟩ := hnear c hcΦ b hb fun x hx ↦ (hbξ x).mp hx ▸ hξ
    obtain ⟨q', hq', h3, -, h4⟩ := hfn c hcΦ ∅ fin_empty fun x hx ↦ (ZFSet.notMem_empty x hx).elim
    refine h2 ξ ((hbξ ξ).mpr rfl) fun x hx ↦ ?_
    have h5 := not_not.mp h3 x hx
    have hqq (hx' : x ∈ c) : ZFSet.pair q x ∈ W ↔ ZFSet.pair q' x ∈ W :=
      (h1 x hx').trans (h4 x hx').symm
    exact ⟨fun h' ↦ (hqq (hcY x hx (.inl h'))).mpr (h5.1 h'),
      fun h' h6 ↦ h5.2 h' ((hqq (hcY x hx (.inr h'))).mp h6)⟩
  obtain ⟨b, hb, hbJ, hcb⟩ := key
  have hoff {q η} : ¬ Off V W Y Z q η ↔ ∀ x ∈ aleph1In V, (ZFSet.pair η x ∈ Y →
      ZFSet.pair q x ∈ W) ∧ (ZFSet.pair η x ∈ Z → ZFSet.pair q x ∉ W) := not_not
  have hfits {m n η} (hm : m ∈ aleph1In V) (hn : n ∈ ZFSet.omega) :
      ¬ Off V W Y Z (ZFSet.pair m n) η ↔ Fits (aleph1In V) S Y Z η m n := by
    refine hoff.trans (forall₂_congr fun x hx ↦ ?_)
    rw [hWm m hm n hn x hx]
  have hempty {η} : ¬ Off V W Y Z ∅ η ↔ ∀ x ∈ aleph1In V, ZFSet.pair η x ∉ Y :=
    hoff.trans (forall₂_congr fun x hx ↦ ⟨fun h h' ↦ hW0 x (h.1 h'),
      fun h ↦ ⟨fun h' ↦ (h h').elim, fun _ ↦ hW0 x⟩⟩)
  refine ⟨ξ, hξ, b, trans (M := V) hΦ hb, (finPart_iff (trans (M := V) hΦ hb)).mpr hb,
    fun η hη ↦ ZFSet.mem_sep.mp (hbJ hη), fun m hm n hn hmn hf ↦ ?_, fun h' ↦ ?_⟩
  · obtain ⟨η, hη, h'⟩ := hcb _ ((hQm _).mpr (.inr ⟨m, hm, n, hn, rfl, hmn⟩))
      ((hfits hm hn).mpr hf)
    exact ⟨η, hη, (hfits hm hn).mp h'⟩
  · obtain ⟨η, hη, h'⟩ := hcb _ ((hQm _).mpr (.inl rfl)) (hempty.mpr h')
    exact ⟨η, hη, hempty.mp h'⟩

end TopologyByExample.Forcing.CompactLSpaces
