/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.GenericLSpace.GroundModel
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Generic nodes catch with labels

Let `Z` be a set of labels in the ground model with a countable set `F₀` of neighbourhoods. Force
with the poset of finite trees of nodes. For each countable ordinal `e`, the pairs of numbers which
fit the tasks catch the columns in the extension with labels in `Z`.

A neighbourhood and a pair of numbers can be reflected to a countable elementary submodel at the
same time, because there are only countably many neighbourhoods. So one level `δ` suffices for all
labels, although the set of labels may be uncountable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees PPointLimit TreePoset PartitionTight SubOstaszewski
  TopologyByExample.Forcing.CompactLSpaces CanjarIteration

section Reflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}}

/-- **Fitting values with labels.** Let `D` be a name of a set of pairs of a neighbourhood and a
pair of numbers. There is a level `δ` above `e` with the following property for each `p` and
each set `A` of neighbourhoods. Suppose that `p` forces that for each `k` some `(O, (k, m))`
with `O ∈ A` belongs to the set. Then for each `r` below `p` and each level `d` from `δ` on, an
extension `s` of `r` forces such a member into the set, where all active nodes of `s` at `d` have
predecessors with numbers less than `k` at `e`, and where finitely many levels depending on `m` are
levels of `s`. -/
private theorem exists_fitting_labelled {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ V)
    (hF₀c : IsCountableIn V F₀) (hD : D ∈ V)
    (hDd : ∀ {s t i}, ZFSet.pair s i ∈ D → (treePoset V).Le t s → ZFSet.pair t i ∈ D)
    (e : Lev V) : ∃ δ : Lev V, e < δ ∧ ∀ (p : ZFSet.{u}) (A : ZFSet.{u} → Prop),
      (∀ r, (treePoset V).Le r p → ∀ k : ℕ, ∃ s, (treePoset V).Le s r ∧ ∃ O ∈ F₀, A O ∧
        ∃ m : ℕ, ZFSet.pair s (ZFSet.pair O (ZFSet.pair (zfNat k) (zfNat m))) ∈ D) →
      ∀ r, (treePoset V).Le r p → ∀ d, δ ≤ d → ∀ F : ℕ → Finset (Lev V),
      ∃ s, (treePoset V).Le s r ∧ ∃ O ∈ F₀, A O ∧ ∃ k m : ℕ,
        ZFSet.pair s (ZFSet.pair O (ZFSet.pair (zfNat k) (zfNat m))) ∈ D ∧
        IsLevel (Rel s) d ∧ (∀ x ∈ F m, IsLevel (Rel s) x) ∧
          ∀ n, Rel s (d, n) (d, n) → ∃ j < k, Rel s (d, n) (e, j) := by
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := V) [D, lev e, ZFSet.omega, F₀] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hD, trans aleph1In_mem (lev_mem e), omega_mem, hF₀⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hK
  obtain ⟨hDK, heK, hωK, hFK⟩ := hK
  have heδ := (lev_mem_model h.height).mp heK
  refine ⟨δ, heδ, fun p A hp r₀ hr₀ d hδd F ↦ ?_⟩
  obtain ⟨r, hrr, hrl, -⟩ := exists_levels_le hr₀.mem_left {δ, d, e}
  have hr := hrr.mem_left
  have ht := isTree hr
  obtain ⟨N, hN⟩ := exists_bound ht
  obtain ⟨r', hr', O, hO, hAO, m₀, hm₀⟩ := hp r (hrr.trans hr₀) N
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hNK : zfNat.{u} N ∈ K :=
    h.model.countable_subset hωK isCountableIn_omega (zfNat_mem_omega N)
  have hOK : O ∈ K := h.model.countable_subset hFK hF₀c hO
  have hrδ : IsLevel (Rel (V := V) r) δ := hrl δ (by simp)
  have hle := h.order
  -- the part of `r` below `δ`
  obtain ⟨y, hry, hy⟩ := exists_part hr h.bot_lt
  have hyP := (treePoset_le.mp hry).2.1
  have hyK : y ∈ K := mem_model h.model h.height h.poset (mem_treePoset.mp hyP).1 fun {u v} huv ↦ by
    have ht := isTree hyP
    have h1 := ht.left huv
    have h2 := ht.right huv
    rw [hy] at h1 h2
    exact ⟨h1.2, h2.2⟩
  obtain ⟨Q, hQK, hQ⟩ : ∃ Q ∈ K, ∀ m : ℕ, ZFSet.pair (zfNat N) (zfNat m) ∈ Q :=
    ⟨_, TreePoset.model_prod_mem h.model hωK hωK, fun m ↦
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega N, zfNat_mem_omega m⟩⟩
  obtain ⟨s, hsK, hs, ⟨m, hm, _, -, rfl, hsm⟩, hsy⟩ := h.exists_mem h.poset
    (R := fun s ↦ (∃ m ∈ ZFSet.omega.{u}, ∃ w ∈ Q, w = ZFSet.pair (zfNat N) m ∧
      ZFSet.pair s (ZFSet.pair O w) ∈ D) ∧ ZFSet.pair s y ∈ (treePoset V).le) (by bdef hne)
    ⟨r', hr'.mem_left, ⟨_, zfNat_mem_omega m₀, _, hQ m₀, rfl, hm₀⟩, hr'.trans hry⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hsr := (treePoset_le.mp hsy).2.2
  rw [hy] at hsr
  obtain ⟨q, hq, hqr, hqs, -, hqn⟩ := ht.exists_common (isTree hs) hrδ hsr
    (fun d hd ↦ level_lt h.model h.height hsK (mem_treePoset.mp hs).1 hd)
    ⟨bot V, h.bot_lt, isLevel_bot hr⟩ (ι := Empty) (ν := Empty.elim) (w := Empty.elim)
    (fun i ↦ i.elim) (fun i ↦ i.elim) fun i ↦ i.elim
  obtain ⟨z, hzr, rfl⟩ := exists_le hr hq hqr
  have hzs : (treePoset V).Le z s := treePoset_le.mpr ⟨hzr.mem_left, hs, hqs⟩
  obtain ⟨x, hxz, hxF, hxn⟩ := exists_levels_le hzr.mem_left (F m)
  have hzd : IsLevel (Rel (V := V) z) d := (hrl d (by simp)).mono hqr.sub
  have hxz' := (treePoset_le.mp hxz).2.2
  refine ⟨x, (hxz.trans hzr).trans hrr, O, hO, hAO, N, m, hDd hsm (hxz.trans hzs),
    hzd.mono hxz'.sub, hxF,
    fun n hn ↦ ?_⟩
  have h1 := hqn (d, n) hδd (hxn (d, n) hzd hn)
  obtain ⟨a, ha⟩ : IsLevel (Rel (V := V) r) e := hrl e (by simp)
  obtain ⟨j, hj⟩ := ht.total h1 ha (heδ.trans_le hδd)
  exact ⟨j, hN _ _ (ht.right hj), hxz'.sub (hqr.sub hj)⟩

end Reflection

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- **Catching with labels.** For each set `Y` of pairs of a task and a label with uncountably many
tasks there are a member `(η, y)` of `Y` and a number `K` such that each pair `(K, m)` fits a task
which has a label in a given neighbourhood of `y`. -/
theorem catchesLabelled_fitRows (hG : IsGeneric (treePoset M.carrier) G) (e : Lev M.carrier)
    {F A p k : ZFSet.{u}} (hFM : F ∈ M.carrier)
    (hF : IsExhaustion (M.extend _ hG).carrier F (lev e))
    (hA : A ∈ (M.extend _ hG).carrier) (hpm : p ∈ (M.extend _ hG).carrier)
    (hp : IsTasks (M.extend _ hG).carrier A p) (hk : k ∈ ZFSet.omega)
    {Z F₀ : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hF₀ : F₀ ∈ M.carrier)
    (hF₀c : IsCountableIn M.carrier F₀) :
    CatchesLabelled (aleph1In (M.extend _ hG).carrier) Z F₀ (fitRows (genericNodes M.carrier G)
      (aleph1In (M.extend _ hG).carrier) ZFSet.omega F A p (lev e))
        (starts (M.extend _ hG).carrier k) (M.extend _ hG).carrier := by
  intro Y hY hYs hYu
  by_contra hno
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_eq hG
  have hω := omega_mem (M := (M.extend _ hG).carrier)
  have hωM := omega_mem (M := M.carrier)
  have hωω := prod_mem hω hω
  obtain ⟨r, hr⟩ : ∃ r, r = fitRows (genericNodes M.carrier G)
    (aleph1In (M.extend _ hG).carrier) ZFSet.omega F A p (lev e) := ⟨_, rfl⟩
  have hrW : r ∈ (M.extend _ hG).carrier := hr ▸ fitRows_mem (genericNodes_mem hG) (hs hFM) hA hpm
    (hs (trans aleph1In_mem (lev_mem e)))
  rw [← hr] at hno
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hZW := hs hZ
  have hFW := hs hF₀
  have hWW := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hωωM := prod_mem hωM hωM
  -- the pairs which fit no task in `Y` with a label in a given neighbourhood
  let X := ZFSet.sep (fun w ↦ ∃ O ∈ F₀, ∃ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
    w = ZFSet.pair O z ∧ ∀ ξ ∈ aleph1In (M.extend _ hG).carrier, ∀ y ∈ Z, ZFSet.pair ξ y ∈ Y →
      Avoids O y → ZFSet.pair ξ z ∉ r) (ZFSet.prod F₀ (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hX : X ∈ (M.extend _ hG).carrier :=
    sep_mem' (prod_mem hFW hωω) (by unfold Avoids; definable_terms)
  have hXm {O z : ZFSet.{u}} (h : ZFSet.pair O z ∈ X) {ξ y : ZFSet.{u}} (hξ : ZFSet.pair ξ y ∈ Y)
      (ha : Avoids O y) : ZFSet.pair ξ z ∉ r := by
    obtain ⟨-, O', -, z', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hYs hξ)
    exact h ξ h1 y h2 hξ ha
  have hXt {η y : ZFSet.{u}} (hηy : ZFSet.pair η y ∈ Y) (K : ℕ) : ∃ O ∈ F₀, Avoids O y ∧
      ∃ m : ℕ, ZFSet.pair O (ZFSet.pair (zfNat K) (zfNat m)) ∈ X := by
    by_contra! hn
    have hL : zfNat.{u} (max K k) ∈ (M.extend _ hG).carrier := trans hω (zfNat_mem_omega _)
    let c := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat (max K k)) m)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hc : c ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hωω
    refine hno ⟨η, y, hηy, c, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωω).mpr ⟨hc, ZFSet.sep_subset⟩,
      _, zfNat_mem_omega (max K k), zfNat_subset_iff.mpr (le_max_right K k), fun m hm ↦
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hm⟩, m, hm, rfl⟩,
          fun z hz ↦ (ZFSet.mem_sep.mp hz).2⟩, fun O hO ha z hz ↦ ?_⟩
    obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hz : ZFSet.pair (zfNat.{u} K) (zfNat m) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
    by_contra! hno'
    refine hn O hO ha m (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hO, hz⟩, O, hO, _, hz, rfl,
      fun ξ _ y' _ hξ ha' h' ↦ hno' ξ y' hξ ?_ ha'⟩)
    rw [hr] at h' ⊢
    obtain ⟨h1, -, h3, d, hd, a, ha, h4, h5⟩ := mem_fitRows.mp h'
    exact mem_fitRows.mpr ⟨h1, zfNat_mem_omega _, h3, d, hd, a, ha, h4,
      fits_mono (zfNat_subset_iff.mpr (le_max_left K k)) h5⟩
  obtain ⟨D, hD, hDX⟩ := exists_isFamily (prod_mem hF₀ hωωM) hG hX ZFSet.sep_subset
  have hle := definable_le (treePoset M.carrier)
  have hP := (treePoset M.carrier).P_mem
  have hDM := hD.mem
  obtain ⟨δ, heδ, hδ⟩ := exists_fitting_labelled hF₀ hF₀c hDM hD.down e
  -- a late task in `Y`
  obtain ⟨β, hβ, hlate⟩ := hp.late_level (lev δ) (h1 ▸ lev_mem δ)
  obtain ⟨ξ, y, hξ, hβξ⟩ := hYu β hβ
  have hyM := trans hZ (ZFSet.pair_mem_prod.mp (hYs hξ)).2
  replace hXt := hXt hξ
  have hξW := (ZFSet.pair_mem_prod.mp (hYs hξ)).1
  -- some condition forces that each number has a value
  obtain ⟨p₀, hp₀, hQ, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ (∃ K ∈ ZFSet.omega.{u}, ∀ s ∈ (treePoset M.carrier).P,
      (treePoset M.carrier).Le s q → ∀ O ∈ F₀, (∀ n ∈ O, n ∉ y) → ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair O (ZFSet.pair K m)) ∉ D) ∨
        ∀ r ∈ (treePoset M.carrier).P, (treePoset M.carrier).Le r q → ∀ K ∈ ZFSet.omega.{u},
          ∃ s ∈ (treePoset M.carrier).P, (treePoset M.carrier).Le s r ∧ ∃ O ∈ F₀,
            (∀ n ∈ O, n ∉ y) ∧ ∃ m ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair O (ZFSet.pair K m)) ∈ D) (by zfdef [hle]) fun q hq _ ↦ by
      by_contra! h
      obtain ⟨-, r, hr, hrq, K, hK, h'⟩ := h q hq (.refl hq)
      obtain ⟨s, hs, hsr, O, hO, ha, m, hm, h⟩ := (h r hr hrq).1 K hK
      exact h' s hs hsr O hO ha m hm h
  have hforce : ∀ r, (treePoset M.carrier).Le r p₀ → ∀ K : ℕ, ∃ s, (treePoset M.carrier).Le s r ∧
      ∃ O ∈ F₀, Avoids O y ∧
        ∃ m : ℕ, ZFSet.pair s (ZFSet.pair O (ZFSet.pair (zfNat K) (zfNat m))) ∈ D := by
    rcases hQ with ⟨K, hK, h⟩ | h
    · obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
      obtain ⟨O, hO, ha, m, hm⟩ := hXt K
      obtain ⟨q, hq, hqD⟩ := (hDX _).mp hm
      obtain ⟨s, hs, hsp, hsq⟩ := hG.directed hp₀ hq
      exact (h s (hG.subset hs) hsp O hO ha _ (zfNat_mem_omega m) (hD.down hqD hsq)).elim
    · intro r hr K
      obtain ⟨s, -, hsr, O, hO, ha, m, hm, hsD⟩ := h r hr.mem_left hr _ (zfNat_mem_omega K)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨s, hsr, O, hO, ha, m, hsD⟩
  replace hδ := hδ p₀ (fun O ↦ Avoids O y) hforce
  obtain ⟨d, hd, a, ha, haf, hpξ⟩ := hp.total ξ hξW
  have hδd := hlate ξ hξW hβξ d hd a hpξ
  have haF : a ∈ finSets M.carrier := finSets_congr h1 ▸ (finPart_iff (trans hA ha)).mp haf
  obtain ⟨d, rfl⟩ := exists_lev (h1 ▸ hd)
  have hδd := lev_mem_lev.mp hδd
  obtain ⟨Fa, hFa⟩ := exists_levels haF
  have hFf (m : ℕ) : {x : Lev M.carrier | ZFSet.pair (zfNat m) (lev x) ∈ F}.Finite :=
    (hF.finite _ (zfNat_mem_omega m)).preimage (f := lev) fun _ _ _ _ h ↦ lev_inj.mp h
  have hdM := trans aleph1In_mem (lev_mem d)
  have heM := trans aleph1In_mem (lev_mem e)
  have haM := trans finSets_mem haF
  have hWM := aleph1In_mem (M := M.carrier)
  classical
  obtain ⟨s, hsG, ⟨O, hO, hOy, K, hK, m, hm, hsD, hsd, hsF, hsa, hse⟩, -⟩ :=
    hG.meets_definable_denseBelow hp₀ (Q := fun s ↦ ∃ O ∈ F₀, (∀ n ∈ O, n ∉ y) ∧
      ∃ K ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair O (ZFSet.pair K m)) ∈ D ∧
      (∃ n ∈ ZFSet.omega.{u}, NodeIn s (lev d) n) ∧
      (∀ x ∈ aleph1In M.carrier, ZFSet.pair m x ∈ F → ∃ n ∈ ZFSet.omega.{u}, NodeIn s x n) ∧
      (∀ x ∈ a, ∃ n ∈ ZFSet.omega.{u}, NodeIn s x n) ∧
      ∀ n ∈ ZFSet.omega.{u}, NodeIn s (lev d) n → ∃ j ∈ K, LinkIn s (lev d) n (lev e) j)
      (by unfold NodeIn LinkIn; zfdef) fun r hr hrp ↦ by
        obtain ⟨s, hsr, O, hO, hOy, K, m, hsD, ⟨n, hn⟩, hsF, hse⟩ :=
          hδ r hrp d hδd.le fun m ↦ (hFf m).toFinset ∪ Fa
        have hlev {x : Lev M.carrier} (hx : x ∈ (hFf m).toFinset ∪ Fa) :
            ∃ n ∈ ZFSet.omega.{u}, NodeIn s (lev x) n := by
          obtain ⟨n, hn⟩ := hsF x hx
          exact ⟨_, zfNat_mem_omega n, nodeIn_iff.mpr hn⟩
        refine ⟨s, hsr.mem_left, hsr, O, hO, hOy, _, zfNat_mem_omega K, _, zfNat_mem_omega m, hsD,
          ⟨_, zfNat_mem_omega n, nodeIn_iff.mpr hn⟩, ball_lev.mpr fun x hx ↦
            hlev (Finset.mem_union_left _ ((hFf m).mem_toFinset.mpr hx)), fun x hx ↦ ?_,
              forall_mem_omega.mpr fun n hn ↦ ?_⟩
        · obtain ⟨x, rfl⟩ := exists_lev ((mem_finSets.mp haF).1 hx)
          exact hlev (Finset.mem_union_right _ ((hFa x).mpr hx))
        · obtain ⟨j, hj, h⟩ := hse n (nodeIn_iff.mp hn)
          exact ⟨_, zfNat_mem_iff.mpr hj, linkIn_iff.mpr h⟩
  have hlev {x : Lev M.carrier} (h : ∃ n ∈ ZFSet.omega.{u}, NodeIn s (lev x) n) :
      IsLevel (Rel (V := M.carrier) s) x := by
    obtain ⟨n, hn⟩ := exists_mem_omega.mp h
    exact ⟨n, nodeIn_iff.mp hn⟩
  -- this condition shows that its pair fits the task
  refine hXm ((hDX _).mpr ⟨s, hsG, hsD⟩) hξ hOy ?_
  obtain ⟨N, hN⟩ := exists_bound (isTree (hG.subset hsG))
  rw [hr]
  refine mem_fitRows.mpr ⟨hξW, hK, hm, _, hd, a, ha, hpξ, _, zfNat_mem_omega N,
    forall_mem_omega.mpr fun n hn ↦ ?_⟩
  obtain ⟨j, hj, hjs, hnj⟩ := exists_same hG hsG (hlev hsd) ((tr_self hG).mp hn)
  obtain ⟨l, hl, hjl⟩ := hse _ (zfNat_mem_omega j) (nodeIn_iff.mpr hjs)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hl hK)
  rw [h1]
  refine ⟨_, zfNat_mem_iff.mpr (hN d j hjs), _, hl, (tr_self hG).mpr hj, ball_lev.mpr fun x hx ↦
    same_of_gen hG ⟨s, hsG, linkIn_iff.mp hjl⟩
      (hx.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le), fun x hx hxd ↦ ?_,
        ball_lev.mpr fun x hx ↦ ?_⟩
  · obtain ⟨x, rfl⟩ := exists_lev ((mem_finSets.mp haF).1 hx)
    exact hnj x (lev_mem_lev.mp hxd) (hlev (hsa _ hx))
  · have hxe : x ≤ e := (hF.le m hm _ hx).elim (fun h ↦ (lev_mem_lev.mp h).le)
      fun h ↦ (lev_inj.mp h).le
    exact hnj x (hxe.trans_lt (heδ.trans hδd)) (hlev (hsF _ (lev_mem x) hx))

end TopologyByExample.Forcing.GenericLSpace
