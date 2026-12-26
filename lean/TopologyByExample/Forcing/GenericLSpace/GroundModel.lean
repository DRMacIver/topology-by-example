/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Ground
public import TopologyByExample.Forcing.CompactLSpaces.Splitting
public import TopologyByExample.Forcing.GenericLSpace.Generic
public import TopologyByExample.Forcing.GenericLSpace.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A ground model with the nodes of a compact L-space

Forcing with finite trees over a model of the generalised continuum hypothesis adds nodes with all
properties which are used in later iterations.

* `catches_fitRows`: for each `e`, the pairs of numbers which fit the tasks catch the columns in the
  extension;
* `linked_of_isTight`: an uncountable family of active nodes contains a pair as in the last
  condition on the nodes of a compact L-space;
* `isGroundNodes`, `isSplittingNodes`: the generic nodes satisfy the conditions of the ground model
  of the constructions of compact L-spaces;
* `exists_ground`: each countable transitive model with the generalised continuum hypothesis has an
  extension with the same `ω₁` in which this hypothesis holds and which contains such nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees SubOstaszewski Runs TopologyByExample.Forcing.CompactLSpaces
  Approximation

local notation "Seqs" => finSeqs ZFSet.omega

/-! ### Pairs in uncountable families -/

section Linked

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}

/-- A sequence with one entry. -/
private theorem single_mem {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ({ZFSet.pair ∅ n} : ZFSet.{u}) ∈ Seqs := by
  refine mem_finSeqs.mpr ⟨insert ∅ ∅, ZFSet.omega_succ ZFSet.omega_zero, fun z hz ↦ ?_,
    fun i hi ↦ ⟨n, ?_, fun y hy ↦ ?_⟩⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  · rw [(ZFSet.mem_insert_iff.mp hi).resolve_right (ZFSet.notMem_empty i)]
    exact ZFSet.mem_singleton.mpr rfl
  · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2

private theorem mem_single {i k n : ZFSet.{u}} :
    ZFSet.pair i k ∈ ({ZFSet.pair ∅ n} : ZFSet.{u}) ↔ i = ∅ ∧ k = n :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

/-- **Pairs in uncountable families.** If the system of sequences of nodes is tight, then an
uncountable family of active nodes with finite sets has the two members required in a compact
L-space. -/
theorem linked_of_isTight (hS : S ∈ V) (hco : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega,
      ∃ k ∈ ZFSet.omega.{u}, ∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d n e k x)
    (htw : ∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, Tr S d n d → ∃ k ∈ ZFSet.omega.{u},
      ¬ Tr S d k d ∧ ∀ x ∈ d, Same S d n d k x)
    (ht : IsTight V Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅)) {E i : ZFSet.{u}}
    (hE : E ∈ V) (hEa : ∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ a ∈ finSets V, Tr E d n a →
      Tr S d n d)
    (hEu : ∀ b ∈ aleph1In V, ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ a ∈ finSets V, b ∈ d ∧
      Tr E d n a) :
    ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ a ∈ finSets V, ∃ d' ∈ aleph1In V,
      ∃ n' ∈ ZFSet.omega, ∃ a' ∈ finSets V, Tr E d n a ∧ Tr E d' n' a' ∧ d ∈ d' ∧
        (Tr S d' n' d ↔ i = ∅) ∧ ∀ x ∈ a, x ∈ d → Same S d' n' d n x := by
  have hW := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hO := objects_mem hS (empty_mem V)
  have hSd := definable_tr hS
  have hEd := definable_tr hE
  have hF := finSets_mem (N := V)
  have hω := omega_mem (M := V)
  have hs : (Seqs : ZFSet.{u}) ∈ V := finSeqs_mem_of_mem hω
  have h0 := empty_mem V
  -- the node `m` agrees with the node `n` below `d` and has the prescribed value at `d`
  let Q (d n a m : ZFSet.{u}) : Prop := Tr E d n a ∧ (∀ x ∈ d, Same S d n d m x) ∧
    (Tr S d m d ↔ i = ∅)
  let E' := ZFSet.sep (fun o ↦ ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ finSets V,
    ∃ m ∈ ZFSet.omega.{u}, Q d n a m ∧ ∃ f ∈ Seqs, ∃ c ∈ finSets V,
      o = ZFSet.pair d (ZFSet.pair f c) ∧ ZFSet.pair ∅ m ∈ f ∧ d ∈ c ∧ ∀ x ∈ a, x ∈ d → x ∈ c)
    (objects V S ∅)
  have hE' : E' ∈ V := sep_mem_of_definable (by unfold Q Same; zfdef [hSd, hEd]) hO
  obtain ⟨β, hβ, hg⟩ := ht E' hE' ZFSet.sep_subset
  obtain ⟨d, hd, n, hn, a, ha, hβd, hEd⟩ := hEu β hβ
  have hdV := trans (aleph1In_mem (M := V)) hd
  have hdn := hEa d hd n hn a ha hEd
  obtain ⟨m, hm, hQ⟩ : ∃ m ∈ ZFSet.omega.{u}, Q d n a m := by
    by_cases h0 : i = ∅
    · exact ⟨n, hn, hEd, fun _ _ ↦ Iff.rfl, iff_of_true hdn h0⟩
    · obtain ⟨k, hk, hkd, hnk⟩ := htw d hd n hn hdn
      exact ⟨k, hk, hEd, hnk, iff_of_false hkd h0⟩
  obtain ⟨k, hk, hmk⟩ := hco d hd β hβd m hm
  have ha' := mem_finSets.mp ha
  -- the object of this member of the family
  have hcV : insert d (a ∩ d) ∈ V := insert_mem hdV (inter_mem (trans finSets_mem ha) hdV)
  have hcF : insert d (a ∩ d) ∈ finSets V := mem_finSets.mpr ⟨fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hd, ha'.1 (ZFSet.mem_inter.mp hx).1],
    (ha'.2.insert d).subset fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).imp_right fun hx ↦
      (ZFSet.mem_inter.mp hx).1⟩
  have hod := ho.mem hd
  have hobj : ZFSet.pair d (ZFSet.pair {ZFSet.pair ∅ m} (insert d (a ∩ d))) ∈ objects V S ∅ := by
    refine mem_objects.mpr ⟨hd, single_mem hm, hcF, ?_, fun x hx ↦ ?_,
      fun i _ j _ n _ k _ h h' hij ↦ (hij ?_).elim⟩
    · rcases hod.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
      exacts [(ZFSet.notMem_empty _ h).elim, .inr h.symm, .inl h]
    · exact (ZFSet.mem_insert_iff.mp hx).symm.imp_left fun hx ↦ (ZFSet.mem_inter.mp hx).2
    · exact (mem_single.mp h).1.trans (mem_single.mp h').1.symm
  have hR : Tr (rights V S ∅) (ZFSet.pair d (ZFSet.pair {ZFSet.pair ∅ m} (insert d (a ∩ d)))) β
      {ZFSet.pair ∅ k} := by
    refine (tr_rights hobj).mpr ⟨hβ, single_mem hk, .inl hβd, fun j hj ↦ ?_,
      fun j _ n _ l _ hjn hjl x hx hxβ ↦ ?_⟩
    · simp only [mem_single]
      exact ⟨fun ⟨_, _, h, _⟩ ↦ ⟨k, hk, h, rfl⟩, fun ⟨_, _, h, _⟩ ↦ ⟨m, hm, h, rfl⟩⟩
    · rw [(mem_single.mp hjn).2, (mem_single.mp hjl).2]
      exact hmk x hx hxβ
  obtain ⟨o, ho', hL⟩ := hg {ZFSet.pair ∅ k} (single_mem hk) ⟨_, ZFSet.mem_sep.mpr ⟨hobj, d, hd, n,
    hn, a, ha, m, hm, hQ, _, single_mem hm, _, hcF, rfl, mem_single.mpr ⟨rfl, rfl⟩,
      ZFSet.mem_insert _ _, fun x hx hxd ↦ ZFSet.mem_insert_of_mem _
        (ZFSet.mem_inter.mpr ⟨hx, hxd⟩)⟩, hR⟩
  obtain ⟨hoO, d₁, hd₁, n₁, hn₁, a₁, ha₁, m₁, hm₁, ⟨hE₁, hQ₁, hQ₁'⟩, f, -, c, -, rfl, hf, hdc,
    hac⟩ := ZFSet.mem_sep.mp ho'
  obtain ⟨-, -, hdβ, -, hL⟩ := (tr_lefts hoO).mp hL
  have hL (x) (hx : x ∈ c) : Same S β k d₁ m₁ x :=
    hL ∅ ZFSet.omega_zero m₁ hm₁ k hk hf (mem_single.mpr ⟨rfl, rfl⟩) x hx
  have hx₁ {x} (hx : x ∈ d₁ ∨ x = d₁) : x ∈ β := by
    rcases hx with hx | rfl
    exacts [(ho.mem hβ).isTransitive.mem_trans hx hdβ, hdβ]
  have key {x} (hx : x ∈ c) (hx' : x ∈ d₁ ∨ x = d₁) : Same S d n d₁ m₁ x := by
    have hxβ := hx₁ hx'
    exact (hQ.2.1 x (hod.isTransitive.mem_trans hxβ hβd)).trans ((hmk x
      (ho.isTransitive.mem_trans hxβ hβ) (.inl hxβ)).trans (hL x hx))
  exact ⟨d₁, hd₁, n₁, hn₁, a₁, ha₁, d, hd, n, hn, a, ha, hE₁, hEd,
    hod.isTransitive.mem_trans hdβ hβd, Iff.trans (key hdc (.inr rfl)) hQ₁', fun x hx hxd ↦
      (key (hac x hx hxd) (.inl hxd)).trans (hQ₁ x hxd).symm⟩

end Linked

/-! ### Catching -/

theorem fits_mono {S o w F e d a K L m : ZFSet.{u}} (hKL : K ⊆ L) (h : Fits S o w F e d a K m) :
    Fits S o w F e d a L m := by
  obtain ⟨J, hJ, h⟩ := h
  refine ⟨J, hJ, fun n hn hnd ↦ ?_⟩
  obtain ⟨j, hj, k, hk, h⟩ := h n hn hnd
  exact ⟨j, hj, k, hKL hk, h⟩

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- **Catching.** For each uncountable set `Y` of tasks in the extension there is a number `K` such
that each pair `(K, m)` fits a task with number in `Y`. -/
theorem catches_fitRows (hG : IsGeneric (treePoset M.carrier) G) (e : Lev M.carrier)
    {F A p k : ZFSet.{u}} (hFM : F ∈ M.carrier)
    (hF : IsExhaustion (M.extend _ hG).carrier F (lev e))
    (hA : A ∈ (M.extend _ hG).carrier) (hpm : p ∈ (M.extend _ hG).carrier)
    (hp : IsTasks (M.extend _ hG).carrier A p) (hk : k ∈ ZFSet.omega) :
    Catches (aleph1In (M.extend _ hG).carrier) (fitRows (genericNodes M.carrier G)
      (aleph1In (M.extend _ hG).carrier) ZFSet.omega F A p (lev e))
        (starts (M.extend _ hG).carrier k) (M.extend _ hG).carrier := by
  intro Y hY hYs hYu
  by_contra! hno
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
  -- the pairs which fit no task in `Y`
  let X := ZFSet.sep (fun z ↦ ∀ ξ ∈ Y, ZFSet.pair ξ z ∉ r) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hX : X ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hωω
  have hXt (K : ℕ) : ∃ m : ℕ, ZFSet.pair (zfNat K) (zfNat m) ∈ X := by
    have hL : zfNat.{u} (max K k) ∈ (M.extend _ hG).carrier := trans hω (zfNat_mem_omega _)
    let c := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat (max K k)) m)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hc : c ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hωω
    obtain ⟨z, hz, h⟩ := hno c (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωω).mpr ⟨hc, ZFSet.sep_subset⟩,
      _, zfNat_mem_omega (max K k), zfNat_subset_iff.mpr (le_max_right K k), fun m hm ↦
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hm⟩, m, hm, rfl⟩,
          fun z hz ↦ (ZFSet.mem_sep.mp hz).2⟩)
    obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hm⟩, fun ξ hξ h' ↦
      h ξ hξ ?_⟩⟩
    rw [hr] at h' ⊢
    obtain ⟨h1, -, h3, d, hd, a, ha, h4, h5⟩ := mem_fitRows.mp h'
    exact mem_fitRows.mpr ⟨h1, zfNat_mem_omega _, h3, d, hd, a, ha, h4,
      fits_mono (zfNat_subset_iff.mpr (le_max_left K k)) h5⟩
  obtain ⟨D, hD, hDX⟩ := exists_isFamily (prod_mem hωM hωM) hG hX ZFSet.sep_subset
  have hle := definable_le (treePoset M.carrier)
  have hP := (treePoset M.carrier).P_mem
  have hDM := hD.mem
  -- some condition forces that each number has a value
  obtain ⟨p₀, hp₀, hQ, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ (∃ K ∈ ZFSet.omega.{u}, ∀ s ∈ (treePoset M.carrier).P,
      (treePoset M.carrier).Le s q → ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair s (ZFSet.pair K m) ∉ D) ∨
        ∀ r ∈ (treePoset M.carrier).P, (treePoset M.carrier).Le r q → ∀ K ∈ ZFSet.omega.{u},
          ∃ s ∈ (treePoset M.carrier).P, (treePoset M.carrier).Le s r ∧ ∃ m ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair K m) ∈ D) (by zfdef [hle]) fun q hq _ ↦ by
      by_contra! h
      obtain ⟨-, r, hr, hrq, K, hK, h'⟩ := h q hq (.refl hq)
      obtain ⟨s, hs, hsr, m, hm, h⟩ := (h r hr hrq).1 K hK
      exact h' s hs hsr m hm h
  have hforce : ∀ r, (treePoset M.carrier).Le r p₀ → ∀ K : ℕ, ∃ s, (treePoset M.carrier).Le s r ∧
      ∃ m : ℕ, ZFSet.pair s (ZFSet.pair (zfNat K) (zfNat m)) ∈ D := by
    rcases hQ with ⟨K, hK, h⟩ | h
    · obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
      obtain ⟨m, hm⟩ := hXt K
      obtain ⟨q, hq, hqD⟩ := (hDX _).mp hm
      obtain ⟨s, hs, hsp, hsq⟩ := hG.directed hp₀ hq
      exact (h s (hG.subset hs) hsp _ (zfNat_mem_omega m) (hD.down hqD hsq)).elim
    · intro r hr K
      obtain ⟨s, -, hsr, m, hm, hsD⟩ := h r hr.mem_left hr _ (zfNat_mem_omega K)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨s, hsr, m, hsD⟩
  obtain ⟨δ, heδ, hδ⟩ := exists_fitting hD hforce e
  -- a late task in `Y`
  obtain ⟨β, hβ, hlate⟩ := hp.late_level (lev δ) (h1 ▸ lev_mem δ)
  obtain ⟨ξ, hξ, hβξ⟩ := hYu β hβ
  obtain ⟨d, hd, a, ha, haf, hpξ⟩ := hp.total ξ (hYs hξ)
  have hδd := hlate ξ (hYs hξ) hβξ d hd a hpξ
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
  obtain ⟨s, hsG, ⟨K, hK, m, hm, hsD, hsd, hsF, hsa, hse⟩, -⟩ :=
    hG.meets_definable_denseBelow hp₀ (Q := fun s ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair K m) ∈ D ∧ (∃ n ∈ ZFSet.omega.{u}, NodeIn s (lev d) n) ∧
      (∀ x ∈ aleph1In M.carrier, ZFSet.pair m x ∈ F → ∃ n ∈ ZFSet.omega.{u}, NodeIn s x n) ∧
      (∀ x ∈ a, ∃ n ∈ ZFSet.omega.{u}, NodeIn s x n) ∧
      ∀ n ∈ ZFSet.omega.{u}, NodeIn s (lev d) n → ∃ j ∈ K, LinkIn s (lev d) n (lev e) j)
      (by unfold NodeIn LinkIn; zfdef) fun r hr hrp ↦ by
        obtain ⟨s, hsr, K, m, hsD, ⟨n, hn⟩, hsF, hse⟩ :=
          hδ r hrp d hδd.le fun m ↦ (hFf m).toFinset ∪ Fa
        have hlev {x : Lev M.carrier} (hx : x ∈ (hFf m).toFinset ∪ Fa) :
            ∃ n ∈ ZFSet.omega.{u}, NodeIn s (lev x) n := by
          obtain ⟨n, hn⟩ := hsF x hx
          exact ⟨_, zfNat_mem_omega n, nodeIn_iff.mpr hn⟩
        refine ⟨s, hsr.mem_left, hsr, _, zfNat_mem_omega K, _, zfNat_mem_omega m, hsD,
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
  refine (ZFSet.mem_sep.mp ((hDX _).mpr ⟨s, hsG, hsD⟩)).2 ξ hξ ?_
  obtain ⟨N, hN⟩ := exists_bound (isTree (hG.subset hsG))
  rw [hr]
  refine mem_fitRows.mpr ⟨hYs hξ, hK, hm, _, hd, a, ha, hpξ, _, zfNat_mem_omega N,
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

/-! ### The ground model -/

/-- The generic nodes can be extended and split. -/
theorem isSplittingNodes (hG : IsGeneric (treePoset M.carrier) G) :
    IsSplittingNodes (M.extend _ hG).carrier (genericNodes M.carrier G) := by
  have h1 := aleph1In_eq hG
  have hle {x y : Lev M.carrier} (h : lev x ∈ lev y ∨ lev x = lev y) : x ≤ y :=
    h.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le
  refine ⟨genericNodes_mem hG, h1 ▸ coherent hG, ?_, ?_⟩
  · rw [h1]
    refine ball_lev.mpr fun d ↦ ball_below.mpr fun e he ↦ forall_mem_omega.mpr fun n ↦ ?_
    obtain ⟨k, hk⟩ := exists_extend hG he n
    exact ⟨_, zfNat_mem_omega k, ball_lev.mpr fun x hx ↦ same_of_gen hG hk (hle hx)⟩
  · rw [h1, finSets_congr h1]
    refine ball_lev.mpr fun e ↦ ?_
    obtain ⟨e', he, h⟩ := exists_split hG e
    refine ⟨_, lev_mem e', lev_mem_lev.mpr he, ball_lev.mpr fun d hd ↦ forall_mem_omega.mpr
      fun n a ha ↦ ?_⟩
    obtain ⟨k, h2, h3, x, hx, h4⟩ := h d (lev_mem_lev.mp hd) n a ha
    refine ⟨_, zfNat_mem_omega k, ball_lev.mpr fun x hx ↦ h2 x (hle hx), fun x hx hxd ↦ ?_,
      _, lev_mem x, .inl (lev_mem_lev.mpr hx), h4⟩
    obtain ⟨x, rfl⟩ := exists_lev ((mem_finSets.mp ha).1 hx)
    exact h3 x (hle hxd) hx

/-- The generic nodes satisfy the conditions of the ground model. -/
theorem isGroundNodes (hG : IsGeneric (treePoset M.carrier) G) :
    IsGroundNodes (M.extend _ hG).carrier (genericNodes M.carrier G) := by
  have h1 := aleph1In_eq hG
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hS := genericNodes_mem hG
  have hco := coherent hG
  have htw := exists_twin hG
  have ht {b} (hb : b ∈ aleph1In (M.extend _ hG).carrier) := isTight hG (h1 ▸ hb)
  rw [← h1] at hco htw
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In (M.extend _ hG).carrier :=
    omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨hS, ⟨hco, ?_, fun e he ↦ ?_, fun E hE hEa hEu i _ ↦ ?_⟩, htw, fun b hb ↦ ht hb⟩
  · rw [h1]
    exact ball_lev.mpr fun d ↦ ⟨_, zfNat_mem_omega 1, (tr_self hG).mpr rfl⟩
  · obtain ⟨p, hp, hpt⟩ := exists_tasks (V := (M.extend _ hG).carrier)
    obtain ⟨F, hF, hFe⟩ := exists_exhaustion (V := M.carrier) (h1 ▸ he)
    have hFe := hFe.mono_model h1
    obtain ⟨e, rfl⟩ := exists_lev (h1 ▸ he)
    exact reading_of_catches hS (hs hF) finSets_mem hp he hFe hpt (fun c hc ↦ by
      obtain ⟨-, K, hK, -, h, -⟩ := ZFSet.mem_sep.mp hc
      exact ⟨K, hK, h⟩) (catches_fitRows hG e hF hFe finSets_mem hp hpt ZFSet.omega_zero)
  · have hf := finSets_mem (N := (M.extend _ hG).carrier)
    obtain ⟨d, hd, n, hn, a, ha, d', hd', n', hn', a', ha', h⟩ := linked_of_isTight (i := i) hS hco
      htw (ht h0) hE (fun d hd n hn a ha hE ↦ (hEa d hd n hn a (trans hf ha) hE).2) fun b hb ↦ by
        obtain ⟨d, hd, n, hn, a, ha, hbd, hE⟩ := hEu b hb
        exact ⟨d, hd, n, hn, a, (finPart_iff ha).mp (hEa d hd n hn a ha hE).1, hbd, hE⟩
    exact ⟨d, hd, n, hn, a, trans hf ha, d', hd', n', hn', a', trans hf ha', h⟩

/-- The rows of pairs which fit the tasks catch the columns, for each countable ordinal `e` and a
suitable exhaustion of `e`. -/
@[expose] def CatchesTasks (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, IsTasks V (finSets V) p ∧ ∀ e ∈ aleph1In V, ∃ F ∈ V, IsExhaustion V F e ∧
    ∀ k ∈ ZFSet.omega, Catches (aleph1In V)
      (fitRows S (aleph1In V) ZFSet.omega F (finSets V) p e) (starts V k) V

theorem catchesTasks (hG : IsGeneric (treePoset M.carrier) G) :
    CatchesTasks (M.extend _ hG).carrier (genericNodes M.carrier G) := by
  have h1 := aleph1In_eq hG
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨p, hp, hpt⟩ := exists_tasks (V := (M.extend _ hG).carrier)
  refine ⟨p, hp, hpt, fun e he ↦ ?_⟩
  obtain ⟨F, hF, hFe⟩ := exists_exhaustion (V := M.carrier) (h1 ▸ he)
  have hFe := hFe.mono_model h1
  obtain ⟨e, rfl⟩ := exists_lev (h1 ▸ he)
  exact ⟨F, hs hF, hFe, fun k hk ↦ catches_fitRows hG e hF hFe finSets_mem hp hpt hk⟩

/-- **The ground model.** Each countable transitive model with the generalised continuum hypothesis
has an extension with the same `ω₁` in which this hypothesis holds, and which contains nodes with
all properties needed for the iterations. -/
theorem exists_ground (M : CTM.{u}) (hM : GCHIn M.carrier) : ∃ N : CTM.{u},
    M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧ GCHIn N.carrier ∧
      ∃ S, IsGroundNodes N.carrier S ∧ IsSplittingNodes N.carrier S ∧
        CatchesTasks N.carrier S := by
  obtain ⟨G, hG, -⟩ := exists_generic M (treePoset M.carrier) (treePoset M.carrier).one_mem_P
  exact ⟨M.extend _ hG, subset_genericExtension _ hG.one_mem, aleph1In_eq hG,
    ccc_small_preserves_gchIn M _ treePoset_hasCCC treePoset_small hM hG, _, isGroundNodes hG,
      isSplittingNodes hG, catchesTasks hG⟩

end TopologyByExample.Forcing.GenericLSpace
