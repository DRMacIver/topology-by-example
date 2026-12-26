/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Transfer
public import TopologyByExample.Forcing.GenericLSpace.TreeReflect
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The nodes given by a generic tree

The union of the conditions in a generic filter for the poset of finite trees is a tree with
countably many nodes at each countable ordinal. The set `genericNodes` of the extension consists of
the triples `(d, n, x)` such that the predecessor at `x` of the node `(d, n)` is active.

* `tr_self`: the node `(d, n)` contains `d` iff it is active;
* `coherent`, `exists_twin`: initial parts of nodes are nodes, and active nodes have twins;
* `exists_same`: the active nodes of a condition approximate all active nodes;
* `exists_extend`, `exists_split`: nodes have successors at all later levels, and can be split
  without changes on a given finite set;
* `isTight`: the system of finite sequences of nodes is tight in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees SubOstaszewski Runs TopologyByExample.Forcing.CompactLSpaces
  Approximation

local notation "Seqs" => finSeqs ZFSet.omega

section Definition

variable (V : Set ZFSet.{u}) [TransitiveModel V] (G : Set ZFSet.{u})

variable {V} in
/-- The relation between nodes given by a generic filter. -/
@[expose] def Gen (u v : Lev V × ℕ) : Prop := ∃ p ∈ G, Rel p u v

/-- The triples `(d, n, x)` such that the predecessor of the node `(d, n)` at `x` is active. -/
@[expose] noncomputable def genericNodes : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ aleph1In V,
    z = ZFSet.pair d (ZFSet.pair n x) ∧ ∃ k ∈ acts, ∃ p ∈ genericSet (treePoset V) G,
      LinkIn p d n x k) (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (aleph1In V)))

end Definition

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {d e x : Lev M.carrier} {n m k : ℕ} {p : ZFSet.{u}}

theorem genericNodes_mem (hG : IsGeneric (treePoset M.carrier) G) :
    genericNodes M.carrier G ∈ (M.extend _ hG).carrier := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hW := hs (aleph1In_mem (M := M.carrier))
  have hω := omega_mem (M := (M.extend _ hG).carrier)
  have hA := acts_mem (V := (M.extend _ hG).carrier)
  have hg : genericSet (treePoset M.carrier) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  exact sep_mem_of_definable (by unfold LinkIn; zfdef) (prod_mem hW (prod_mem hω hW))

theorem tr_genericNodes (hG : IsGeneric (treePoset M.carrier) G) :
    Tr (genericNodes M.carrier G) (lev d) (zfNat n) (lev x) ↔
      ∃ k, Act k ∧ Gen G (d, n) (x, k) := by
  have h {k : ℕ} : (∃ p ∈ genericSet (treePoset M.carrier) G, LinkIn p (lev d) (zfNat n) (lev x)
      (zfNat k)) ↔ Gen G (d, n) (x, k) := by
    simp only [mem_genericSet hG.subset, linkIn_iff, Gen]
  constructor
  · intro ht
    obtain ⟨-, _, -, _, -, _, -, he, hk⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨k, hk, h'⟩ := bex_acts.mp hk
    exact ⟨k, hk, h.mp h'⟩
  · rintro ⟨k, hk, h'⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨lev_mem d, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, lev_mem x⟩⟩, _, lev_mem d, _, zfNat_mem_omega n, _, lev_mem x, rfl,
        bex_acts.mpr ⟨k, hk, h.mpr h'⟩⟩

/-! ### The generic tree -/

theorem rel_mono {q : ZFSet.{u}} (h : (treePoset M.carrier).Le q p) {u v : Lev M.carrier × ℕ}
    (hp : Rel p u v) : Rel q u v :=
  (treePoset_le.mp h).2.2.sub hp

/-- Finitely many links belong to one condition of the filter. -/
theorem exists_links (hG : IsGeneric (treePoset M.carrier) G) (hp : p ∈ G)
    {A : Set ((Lev M.carrier × ℕ) × (Lev M.carrier × ℕ))} (hA : A.Finite)
    (h : ∀ z ∈ A, Gen G z.1 z.2) :
    ∃ q ∈ G, (treePoset M.carrier).Le q p ∧ ∀ z ∈ A, Rel q z.1 z.2 := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, (treePoset M.carrier).le_refl p (hG.subset hp), fun _ h ↦ h.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨q, hq, hqp, hqA⟩ := ih fun z hz ↦ h z (.inr hz)
    obtain ⟨r, hr, hra⟩ := h a (.inl rfl)
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hr
    refine ⟨s, hs, hsq.trans hqp, fun z hz ↦ ?_⟩
    rcases hz with rfl | hz
    exacts [rel_mono hsr hra, rel_mono hsq (hqA z hz)]

/-- Conditions of the filter have extensions in the filter with a given node. -/
theorem exists_node (hG : IsGeneric (treePoset M.carrier) G) (hp : p ∈ G) (d : Lev M.carrier)
    (n : ℕ) : ∃ q ∈ G, (treePoset M.carrier).Le q p ∧ Rel q (d, n) (d, n) := by
  have hd := trans aleph1In_mem (lev_mem d)
  have hn : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  obtain ⟨q, hq, h, hqp⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ NodeIn q (lev d) (zfNat n)) (by unfold NodeIn; zfdef) fun r hr _ ↦ by
      obtain ⟨s, hs, hsd, -⟩ := exists_level_le hr d
      obtain ⟨t, ht, hts, htn⟩ := (isTree hs.mem_left).exists_node hsd n
      obtain ⟨t, h, rfl⟩ := exists_le hs.mem_left ht hts
      exact ⟨t, h.mem_left, h.trans hs, nodeIn_iff.mpr htn⟩
  exact ⟨q, hq, hqp, nodeIn_iff.mp h⟩

theorem gen_self (hG : IsGeneric (treePoset M.carrier) G) (d : Lev M.carrier) (n : ℕ) :
    Gen G (d, n) (d, n) := by
  obtain ⟨q, hq, -, h⟩ := exists_node hG hG.one_mem d n
  exact ⟨q, hq, h⟩

theorem gen_trans (hG : IsGeneric (treePoset M.carrier) G) {u v w : Lev M.carrier × ℕ}
    (h : Gen G u v) (h' : Gen G v w) : Gen G u w := by
  obtain ⟨p, hp, h⟩ := h
  obtain ⟨q, hq, h'⟩ := h'
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  exact ⟨r, hr, (isTree (hG.subset hr)).trans (rel_mono hrp h) (rel_mono hrq h')⟩

theorem gen_uniq (hG : IsGeneric (treePoset M.carrier) G) {u : Lev M.carrier × ℕ}
    (h : Gen G u (e, n)) (h' : Gen G u (e, m)) : n = m := by
  obtain ⟨p, hp, h⟩ := h
  obtain ⟨q, hq, h'⟩ := h'
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  exact (isTree (hG.subset hr)).uniq (rel_mono hrp h) (rel_mono hrq h')

theorem gen_total (hG : IsGeneric (treePoset M.carrier) G) (n : ℕ) (h : e ≤ d) :
    ∃ k, Gen G (d, n) (e, k) := by
  rcases h.eq_or_lt with rfl | h
  · exact ⟨n, gen_self hG _ _⟩
  obtain ⟨p, hp, -, h1⟩ := exists_node hG hG.one_mem d n
  obtain ⟨q, hq, hqp, h2⟩ := exists_node hG hp e 0
  obtain ⟨k, hk⟩ := (isTree (hG.subset hq)).total (rel_mono hqp h1) h2 h
  exact ⟨k, q, hq, hk⟩

/-- The value of a node at an ordinal is the kind of its predecessor. -/
theorem tr_iff_act (hG : IsGeneric (treePoset M.carrier) G) (h : Gen G (d, n) (x, k)) :
    Tr (genericNodes M.carrier G) (lev d) (zfNat n) (lev x) ↔ Act k := by
  rw [tr_genericNodes hG]
  exact ⟨fun ⟨j, hj, h'⟩ ↦ gen_uniq hG h h' ▸ hj, fun hk ↦ ⟨k, hk, h⟩⟩

theorem tr_self (hG : IsGeneric (treePoset M.carrier) G) :
    Tr (genericNodes M.carrier G) (lev d) (zfNat n) (lev d) ↔ Act n :=
  tr_iff_act hG (gen_self hG d n)

/-- A node and its predecessor have the same values. -/
theorem same_of_gen (hG : IsGeneric (treePoset M.carrier) G) (h : Gen G (d, n) (e, k))
    (hx : x ≤ e) : Same (genericNodes M.carrier G) (lev d) (zfNat n) (lev e) (zfNat k) (lev x) := by
  obtain ⟨j, hj⟩ := gen_total hG k hx
  exact (tr_iff_act hG (gen_trans hG h hj)).trans (tr_iff_act hG hj).symm

theorem coherent (hG : IsGeneric (treePoset M.carrier) G) : ∀ d ∈ aleph1In M.carrier, ∀ e ∈ d,
    ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega.{u}, ∀ x ∈ aleph1In M.carrier, x ∈ e ∨ x = e →
      Same (genericNodes M.carrier G) d n e k x := by
  refine ball_lev.mpr fun d ↦ ball_below.mpr fun e he ↦ forall_mem_omega.mpr fun n ↦ ?_
  obtain ⟨k, hk⟩ := gen_total hG n he.le
  refine ⟨_, zfNat_mem_omega k, ball_lev.mpr fun x hx ↦ same_of_gen hG hk ?_⟩
  exact hx.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le

/-- Active nodes have twins which are not active. -/
theorem exists_twin (hG : IsGeneric (treePoset M.carrier) G) : ∀ d ∈ aleph1In M.carrier,
    ∀ n ∈ ZFSet.omega, Tr (genericNodes M.carrier G) d n d → ∃ k ∈ ZFSet.omega.{u},
      ¬ Tr (genericNodes M.carrier G) d k d ∧
        ∀ x ∈ d, Same (genericNodes M.carrier G) d n d k x := by
  refine ball_lev.mpr fun d ↦ forall_mem_omega.mpr fun n hn ↦ ?_
  have hn := (tr_self hG).mp hn
  have hr : rep n = rep (n - 1) := by
    unfold rep
    unfold Act at hn
    split_ifs <;> omega
  refine ⟨_, zfNat_mem_omega (n - 1), fun h ↦ ?_, ball_below.mpr fun x hx ↦ ?_⟩
  · have h := (tr_self hG).mp h
    unfold Act at h hn
    omega
  · obtain ⟨k, hk⟩ := gen_total hG n hx.le
    refine (tr_iff_act hG hk).trans (tr_iff_act hG ?_).symm
    obtain ⟨p, hp, hk⟩ := hk
    exact ⟨p, hp, (isTree (hG.subset hp)).twin hr hk hx⟩

/-- The active nodes of a condition at one of its levels approximate all active nodes at this level
on the other levels of the condition. -/
theorem exists_same (hG : IsGeneric (treePoset M.carrier) G) (hp : p ∈ G)
    (hd : IsLevel (Rel (V := M.carrier) p) d) (hn : Act n) :
    ∃ m, Act m ∧ Rel p (d, m) (d, m) ∧ ∀ x < d, IsLevel (Rel (V := M.carrier) p) x →
      Same (genericNodes M.carrier G) (lev d) (zfNat n) (lev d) (zfNat m) (lev x) := by
  obtain ⟨q, hq, hqp, h⟩ := exists_node hG hp d n
  obtain ⟨m, hm, hpm, h'⟩ := (treePoset_le.mp hqp).2.2.approx hn h hd
  refine ⟨m, hm, hpm, fun x hx ⟨l, hl⟩ ↦ ?_⟩
  have ht := isTree (hG.subset hq)
  obtain ⟨i, hi⟩ := ht.total h (rel_mono hqp hl) hx
  obtain ⟨j, hj⟩ := ht.total (rel_mono hqp hpm) (rel_mono hqp hl) hx
  exact (tr_iff_act hG ⟨q, hq, hi⟩).trans ((h' hx ⟨l, hl⟩ hi hj).trans
    (tr_iff_act hG ⟨q, hq, hj⟩).symm)

/-- Each node has successors at all later levels. -/
theorem exists_extend (hG : IsGeneric (treePoset M.carrier) G) (hed : e < d) (n : ℕ) :
    ∃ k, Gen G (d, k) (e, n) := by
  have hd := trans aleph1In_mem (lev_mem d)
  have he := trans aleph1In_mem (lev_mem e)
  have hn : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  have hω := omega_mem (M := M.carrier)
  obtain ⟨p, hp, -, hpe⟩ := exists_node hG hG.one_mem e n
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ k ∈ ZFSet.omega.{u}, LinkIn q (lev d) k (lev e) (zfNat n))
    (by unfold LinkIn; zfdef) fun r hr hrp ↦ by
      obtain ⟨s, hs, hsd, -⟩ := exists_level_le hr d
      obtain ⟨t, ht, hts, -, htn⟩ := (isTree hs.mem_left).exists_above
        (rel_mono (hs.trans hrp) hpe)
      obtain ⟨k, hk⟩ := htn d hsd hed
      obtain ⟨t, h, rfl⟩ := exists_le hs.mem_left ht hts
      exact ⟨t, h.mem_left, h.trans hs, _, zfNat_mem_omega k, linkIn_iff.mpr hk⟩
  obtain ⟨k, hk⟩ := exists_mem_omega.mp h
  exact ⟨k, q, hq, linkIn_iff.mp hk⟩

/-- **Splitting.** For each `e` there is `e' > e` such that for each node above `e'` and each finite
set `a` there is a node at the same level which has the same values up to `e` and on `a`, but
a different value at some ordinal between `e` and `e'`. -/
theorem exists_split (hG : IsGeneric (treePoset M.carrier) G) (e : Lev M.carrier) :
    ∃ e' : Lev M.carrier, e < e' ∧ ∀ d, e' < d → ∀ n, ∀ a ∈ finSets M.carrier, ∃ k,
      (∀ x ≤ e, Same (genericNodes M.carrier G) (lev d) (zfNat k) (lev d) (zfNat n) (lev x)) ∧
      (∀ x ≤ d, lev x ∈ a →
        Same (genericNodes M.carrier G) (lev d) (zfNat k) (lev d) (zfNat n) (lev x)) ∧
        ∃ x < e',
          ¬ Same (genericNodes M.carrier G) (lev d) (zfNat k) (lev d) (zfNat n) (lev x) := by
  have hω := omega_mem (M := M.carrier)
  have he := trans aleph1In_mem (lev_mem e)
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := M.carrier) [lev e] (by simpa using he)
  have heδ : e < δ := (lev_mem_model h.height).mp (hK _ (by simp))
  refine ⟨δ, heδ, fun d hδd n a ha ↦ ?_⟩
  have hd := trans aleph1In_mem (lev_mem d)
  have hδ := trans aleph1In_mem (lev_mem δ)
  have hn : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  have haM := trans finSets_mem ha
  have hA := acts_mem (V := M.carrier)
  obtain ⟨F, hF⟩ := exists_levels ha
  obtain ⟨p, hp, -, hpn⟩ := exists_node hG hG.one_mem d n
  obtain ⟨q, hq, hQ, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ k ∈ ZFSet.omega.{u},
      (∃ j ∈ ZFSet.omega.{u}, LinkIn q (lev d) (zfNat n) (lev e) j ∧ LinkIn q (lev d) k (lev e) j) ∧
      (∀ x ∈ a, x ∈ lev d ∨ x = lev d → ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        LinkIn q (lev d) (zfNat n) x i ∧ LinkIn q (lev d) k x j ∧ (i ∈ acts ↔ j ∈ acts)) ∧
      ∃ x ∈ lev δ, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        LinkIn q (lev d) (zfNat n) x i ∧ LinkIn q (lev d) k x j ∧ ¬ (i ∈ acts ↔ j ∈ acts))
    (by unfold LinkIn; zfdef) fun r hr hrp ↦ by
      classical
      obtain ⟨s, hs, hsF, -⟩ := exists_levels_le hr (insert e F)
      have ht := isTree hs.mem_left
      have hsn := rel_mono (hs.trans hrp) hpn
      obtain ⟨x, hex, hxδ, hx⟩ := h.exists_between heδ (finite_levels ht)
      have hse : IsLevel (Rel (V := M.carrier) s) e := hsF e (Finset.mem_insert_self _ _)
      have htot {y} (hy : IsLevel (Rel (V := M.carrier) s) y) (hyd : y ≤ d) :
          ∃ i, Rel s (d, n) (y, i) := by
        rcases hyd.eq_or_lt with rfl | hyd
        · exact ⟨n, hsn⟩
        · obtain ⟨l, hl⟩ := hy
          exact ht.total hsn hl hyd
      obtain ⟨t, k, ht', hts, -, hk1, hk2, i, j, hi, hj, hAj, hAi⟩ :=
        ht.exists_split hsn hx ⟨e, hex, hse⟩ (hxδ.trans hδd)
      obtain ⟨t, h, rfl⟩ := exists_le hs.mem_left ht' hts
      obtain ⟨l, hl⟩ := htot hse (heδ.trans hδd).le
      refine ⟨t, h.mem_left, h.trans hs, _, zfNat_mem_omega k, ⟨_, zfNat_mem_omega l,
        linkIn_iff.mpr (hts.sub hl), linkIn_iff.mpr (hk1 _ hl hex)⟩, fun y hy hyd ↦ ?_, _,
          lev_mem_lev.mpr hxδ, _, zfNat_mem_omega i, _, zfNat_mem_omega j, linkIn_iff.mpr hi,
            linkIn_iff.mpr hj, by rw [zfNat_mem_acts, zfNat_mem_acts]; tauto⟩
      obtain ⟨y, rfl⟩ := exists_lev ((mem_finSets.mp ha).1 hy)
      obtain ⟨i, hi⟩ := htot (hsF y (Finset.mem_insert_of_mem ((hF y).mpr hy)))
        (hyd.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le)
      obtain ⟨j, hj, hij⟩ := hk2 _ _ hi
      exact ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega j, linkIn_iff.mpr (hts.sub hi),
        linkIn_iff.mpr hj, by rwa [zfNat_mem_acts, zfNat_mem_acts]⟩
  obtain ⟨k, ⟨j, hj1, hj2⟩, h1, x, hx, i, i', hi, hi', hii⟩ := by
    simpa only [exists_mem_omega] using hQ
  obtain ⟨x, rfl⟩ := exists_lev ((isOrdinal_aleph1In (M := M.carrier)).isTransitive.mem_trans hx
    (lev_mem δ))
  simp only [linkIn_iff, zfNat_mem_acts] at hj1 hj2 hi hi' hii
  refine ⟨k, fun y hy ↦ (same_of_gen hG ⟨q, hq, hj2⟩ hy).trans
    (same_of_gen hG ⟨q, hq, hj1⟩ hy).symm, fun y hyd hy ↦ ?_, x, lev_mem_lev.mp hx, fun h ↦ hii ?_⟩
  · obtain ⟨i, j, hi, hj, hij⟩ := h1 _ hy (hyd.lt_or_eq.imp lev_mem_lev.mpr lev_inj.mpr)
    rw [linkIn_iff] at hi hj
    rw [zfNat_mem_acts, zfNat_mem_acts] at hij
    exact (tr_iff_act hG ⟨q, hq, hj⟩).trans (hij.symm.trans (tr_iff_act hG ⟨q, hq, hi⟩).symm)
  · exact (tr_iff_act hG ⟨q, hq, hi⟩).symm.trans (h.symm.trans (tr_iff_act hG ⟨q, hq, hi'⟩))

/-! ### Tightness -/

/-- The extension has the same `ω₁`. -/
theorem aleph1In_eq (hG : IsGeneric (treePoset M.carrier) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M _ treePoset_hasCCC hG

/-- **Tightness.** For each set `E` of finite sequences of nodes with finite sets in the extension,
there is a countable ordinal `β` such that a sequence of nodes at `β` with an extension in `E` is
approximated by a member of `E` at an earlier level. -/
theorem isTight (hG : IsGeneric (treePoset M.carrier) G) {b : ZFSet.{u}}
    (hb : b ∈ aleph1In M.carrier) :
    IsTight (M.extend _ hG).carrier Seqs
      (objects (M.extend _ hG).carrier (genericNodes M.carrier G) b)
      (lefts (M.extend _ hG).carrier (genericNodes M.carrier G) b)
      (rights (M.extend _ hG).carrier (genericNodes M.carrier G) b) := by
  intro E hE hEO
  have h1 := aleph1In_eq hG
  have hF : finSets (M.extend _ hG).carrier = finSets M.carrier := finSets_congr h1
  have hsV : (Seqs : ZFSet.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hT : triples M.carrier ∈ M.carrier :=
    prod_mem aleph1In_mem (prod_mem hsV finSets_mem)
  obtain ⟨D, hD, hDE⟩ := exists_isFamily hT hG hE fun o ho ↦ by
    obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects (hEO ho)
    obtain ⟨hd, hf, ha, -⟩ := mem_objects.mp (hEO ho)
    exact ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hd, ZFSet.pair_mem_prod.mpr ⟨hf, hF ▸ ha⟩⟩
  obtain ⟨b, rfl⟩ := exists_lev hb
  obtain ⟨δ, -, hδ⟩ := exists_later hD b
  refine ⟨lev δ, h1 ▸ lev_mem δ, fun t ht ⟨o, ho, hR⟩ ↦ ?_⟩
  obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects (hEO ho)
  obtain ⟨hd, hf, ha, -, -, hap⟩ := mem_objects.mp (hEO ho)
  obtain ⟨-, -, hδd, hft, hsame⟩ := (tr_rights (hEO ho)).mp hR
  rw [h1] at hd hsame
  obtain ⟨d, rfl⟩ := exists_lev hd
  have hδd : δ ≤ d := hδd.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le
  obtain ⟨p₀, hp₀, hpD⟩ := (hDE _).mp ho
  let S := genericNodes M.carrier G
  -- a condition which contains the nodes and the places where they differ
  have hsep (z : ℕ × ℕ) : ∃ A : Set ((Lev M.carrier × ℕ) × (Lev M.carrier × ℕ)), A.Finite ∧
      (∀ z ∈ A, Gen G z.1 z.2) ∧
        ((∃ x ≤ b, ¬ Same S (lev d) (zfNat z.1) (lev d) (zfNat z.2) (lev x)) →
          ∃ e ≤ b, ∃ k l, ((d, z.1), (e, k)) ∈ A ∧ ((d, z.2), (e, l)) ∈ A ∧ ¬ (Act k ↔ Act l)) := by
    by_cases h : ∃ x ≤ b, ¬ Same S (lev d) (zfNat z.1) (lev d) (zfNat z.2) (lev x)
    · obtain ⟨x, hx, h⟩ := h
      have hxd : x ≤ d := by
        obtain ⟨-, -, -, hbd, -⟩ := mem_objects.mp (hEO ho)
        exact hx.trans (hbd.elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le)
      obtain ⟨k, hk⟩ := gen_total hG z.1 hxd
      obtain ⟨l, hl⟩ := gen_total hG z.2 hxd
      refine ⟨{((d, z.1), (x, k)), ((d, z.2), (x, l))}, Set.toFinite _, ?_, fun _ ↦
        ⟨x, hx, k, l, .inl rfl, .inr rfl, fun h' ↦ h ?_⟩⟩
      · rintro _ (rfl | rfl)
        exacts [hk, hl]
      · exact (tr_iff_act hG hk).trans (h'.trans (tr_iff_act hG hl).symm)
    · exact ⟨∅, Set.finite_empty, fun _ h ↦ h.elim, fun h' ↦ (h h').elim⟩
  choose A hAf hAG hA using hsep
  obtain ⟨l, hl, hfl⟩ := mem_finSeqs.mp hf
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  let I : Set ℕ := {n | ∃ i : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f}
  have hI : I.Finite := by
    have h (i : ℕ) : {n : ℕ | ZFSet.pair (zfNat i) (zfNat n) ∈ f}.Finite :=
      Set.Subsingleton.finite fun n hn m hm ↦ zfNat_injective (seq_unique hf hn hm)
    refine ((Set.finite_le_nat l).biUnion fun i _ ↦ h i).subset ?_
    rintro n ⟨i, hi⟩
    exact Set.mem_biUnion (zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfl.1 hi)).1).le hi
  obtain ⟨p, hp, hpp, hpA⟩ := exists_links hG hp₀
    (A := (fun n ↦ ((d, n), (d, n))) '' I ∪ ⋃ z ∈ I ×ˢ I, A z)
    ((hI.image _).union ((hI.prod hI).biUnion fun z _ ↦ hAf z)) (by
      rintro z (⟨n, -, rfl⟩ | hz)
      · exact gen_self hG d n
      · obtain ⟨w, -, hz⟩ := Set.mem_iUnion₂.mp hz
        exact hAG w z hz)
  have hpP := hG.subset hp
  -- an earlier member of the family
  have hfM := trans hsV hf
  have hFM := finSets_mem (N := M.carrier)
  have hdM := trans aleph1In_mem (lev_mem d)
  have hδM := trans aleph1In_mem (lev_mem δ)
  have hDM := hD.mem
  obtain ⟨s, hs, ⟨d', hd', f', hf', a', ha', hsD, hff, hl'⟩, hsp⟩ :=
    hG.meets_definable_denseBelow hp (Q := fun s ↦ ∃ d' ∈ lev δ, ∃ f' ∈ (Seqs : ZFSet.{u}),
      ∃ a' ∈ finSets M.carrier, ZFSet.pair s (ZFSet.pair d' (ZFSet.pair f' a')) ∈ D ∧
        SameDom f f' ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ n' ∈ ZFSet.omega.{u},
          ZFSet.pair i n ∈ f → ZFSet.pair i n' ∈ f' → LinkIn s (lev d) n d' n')
      (by unfold SameDom LinkIn; zfdef) fun r hr hrp ↦ by
        obtain ⟨s, hsr, d', hd', f', hf', a', hsD, hff, h⟩ := hδ r hr d hδd f a
          (hD.down hpD (hrp.trans hpp))
          (fun i n hi ↦ rel_mono hrp (hpA _ (.inl ⟨n, ⟨i, hi⟩, rfl⟩)))
          fun i j n m hi hj hij ↦ by
            obtain ⟨x, hx, hxb, h⟩ := hap _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _
              (zfNat_mem_omega n) _ (zfNat_mem_omega m) hi hj fun h ↦ hij (zfNat_injective h)
            obtain ⟨x, rfl⟩ := exists_lev (h1 ▸ hx)
            obtain ⟨e, he, k, l, hk, hl, hkl⟩ := hA (n, m) ⟨x, hxb.elim
              (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le, h⟩
            have h3 (z) (hz : z ∈ A (n, m)) : Rel r z.1 z.2 := rel_mono hrp (hpA z
              (.inr (Set.mem_biUnion (x := (n, m)) ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ hz)))
            exact ⟨e, he, k, l, h3 _ hk, h3 _ hl, hkl⟩
        have ha' := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp
          (ZFSet.pair_mem_prod.mp (hD.sub hsD)).2).2).2
        exact ⟨s, hsr.mem_left, hsr, _, lev_mem_lev.mpr hd', f', hf', a', ha', hsD, hff,
          forall_mem_omega.mpr fun i ↦ forall_mem_omega.mpr fun n ↦ forall_mem_omega.mpr
            fun n' hi hi' ↦ linkIn_iff.mpr (h i n n' hi hi')⟩
  obtain ⟨d', rfl⟩ := exists_lev ((isOrdinal_aleph1In (M := M.carrier)).isTransitive.mem_trans hd'
    (lev_mem δ))
  have ho' := (hDE _).mpr ⟨s, hs, hsD⟩
  have hdδ := lev_mem_lev.mp hd'
  obtain ⟨-, -, -, -, had, -⟩ := mem_objects.mp (hEO ho')
  refine ⟨_, ho', (tr_lefts (hEO ho')).mpr ⟨h1 ▸ lev_mem δ, ht, hd', fun i hi ↦
    (hff i hi).symm.trans (hft i hi), fun i hi ↦ forall_mem_omega.mpr fun n' ↦ forall_mem_omega.mpr
      fun k hn' hk x hx ↦ ?_⟩⟩
  obtain ⟨n, hn, hin⟩ := (hff i hi).mpr ⟨_, zfNat_mem_omega n', hn'⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨x, rfl⟩ := exists_lev ((mem_finSets.mp ha').1 hx)
  have hxd : x ≤ d' := (had _ hx).elim (fun h ↦ (lev_mem_lev.mp h).le) fun h ↦ (lev_inj.mp h).le
  have h2 := same_of_gen hG ⟨s, hs, linkIn_iff.mp
    (hl' i hi _ (zfNat_mem_omega n) _ (zfNat_mem_omega n') hin hn')⟩ hxd
  exact (hsame i hi _ (zfNat_mem_omega n) _ (zfNat_mem_omega k) hin hk _ (lev_mem x)
    (.inl (lev_mem_lev.mpr (hxd.trans_lt hdδ)))).symm.trans h2

end TopologyByExample.Forcing.GenericLSpace
