import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w

/-- Auxiliary: above any two points of a directed order without maximal elements there is a point
strictly above the first and weakly above the second. -/
private theorem exists_gt_upper {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)]
    [NoMaxOrder Idx] (x y : Idx) : ∃ z, x < z ∧ y ≤ z := by
  obtain ⟨u, hxu, hyu⟩ := exists_ge_ge x y
  obtain ⟨z, hz⟩ := exists_gt u
  exact ⟨z, lt_of_le_of_lt hxu hz, le_trans hyu hz.le⟩

/-- Auxiliary: the chain `x₀, g x₀ 0, g (·) 1, …` obtained by iterating the step function `g`. -/
private def cofSeq {Idx : Type v} (g : Idx → ℕ → Idx) (x0 : Idx) : ℕ → Idx
  | 0 => x0
  | n + 1 => g (cofSeq g x0 n) n

private theorem cofSeq_succ {Idx : Type v} (g : Idx → ℕ → Idx) (x0 : Idx) (n : ℕ) :
    cofSeq g x0 (n + 1) = g (cofSeq g x0 n) n :=
  rfl

/-- Engelking 2.5.D.inverse-sequences-suffice (proof claim): a countable infinite directed set
contains a cofinal subset that is linearly ordered and order-isomorphic to the positive integers.
Stated for a partial order, since "similar to `ℕ`" needs antisymmetry, and for infinite index sets,
since a finite directed set has no cofinal chain of type `ℕ`. -/
theorem exists_strictMono_cofinal_of_countable_infinite_directed
    {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)] [Countable Idx] [Infinite Idx]
    [NoMaxOrder Idx] :
    ∃ f : ℕ+ → Idx, StrictMono f ∧ ∀ σ : Idx, ∃ i : ℕ+, σ ≤ f i := by
  have : Nonempty Idx := Infinite.nonempty Idx
  obtain ⟨e, he⟩ := exists_surjective_nat Idx
  have step : ∀ x : Idx, ∀ n : ℕ, ∃ z, x < z ∧ e n ≤ z :=
    fun x n => exists_gt_upper x (e n)
  choose g hg using step
  have hmono : StrictMono (cofSeq g (e 0)) :=
    strictMono_nat_of_lt_succ fun n => by
      rw [cofSeq_succ]
      exact (hg _ n).1
  refine ⟨fun i : ℕ+ => cofSeq g (e 0) i, fun i j h => hmono ((PNat.coe_lt_coe i j).2 h), ?_⟩
  intro σ
  obtain ⟨n, hn⟩ := he σ
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  show σ ≤ cofSeq g (e 0) (n + 1)
  rw [cofSeq_succ, ← hn]
  exact (hg _ n).2

/-- Auxiliary: restriction of an inverse system over `Idx` along a monotone `f : ℕ+ → Idx`, giving an
inverse sequence whose bonding maps are those of `S` between the points `f i`. -/
private def seqOf {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) :
    InverseSystem ℕ+ (fun i => X (f i)) where
  bond i j := S.bond (f i) (f j)
  continuous_bond _ _ h := S.continuous_bond _ _ (hmono h)
  bond_comp _ _ _ hτ hρ := S.bond_comp _ _ _ (hmono hτ) (hmono hρ)
  bond_self σ := S.bond_self (f σ)
  directed := pnat_directed

/-- Auxiliary: for a thread `y` of the restricted sequence, the coordinates `y_k1`, `y_k2` push down to
a common value at any `ρ` lying below both `f k1` and `f k2`. -/
private theorem seq_key {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f)
    (y : (seqOf S f hmono).Limit) {ρ : Idx} {k1 k2 : ℕ+} (h1 : ρ ≤ f k1) (h2 : ρ ≤ f k2) :
    S.bond (f k1) ρ (y.1 k1) = S.bond (f k2) ρ (y.1 k2) := by
  have hstep : ∀ i m : ℕ+, i ≤ m → ρ ≤ f i → S.bond (f i) ρ (y.1 i) = S.bond (f m) ρ (y.1 m) := by
    intro i m him hi
    have hthr : S.bond (f m) (f i) (y.1 m) = y.1 i := y.2 m i him
    rw [← hthr]
    exact congrFun (S.bond_comp (f m) (f i) ρ hi (hmono him)) (y.1 m)
  calc S.bond (f k1) ρ (y.1 k1) = S.bond (f (max k1 k2)) ρ (y.1 (max k1 k2)) :=
        hstep k1 _ (le_max_left k1 k2) h1
    _ = S.bond (f k2) ρ (y.1 k2) := (hstep k2 _ (le_max_right k1 k2) h2).symm

/-- Auxiliary: restriction of a thread of `S` to the indices `f i`. -/
private def toSeqLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) (x : S.Limit) :
    (seqOf S f hmono).Limit :=
  ⟨fun i => x.1 (f i), fun i j h => x.2 (f i) (f j) (hmono h)⟩

/-- Auxiliary: extension of a thread of the restricted sequence to all indices, using a cofinal choice
`c` with `σ ≤ f (c σ)`. -/
private def fromSeqLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f)
    (c : Idx → ℕ+) (hc : ∀ σ, σ ≤ f (c σ)) (y : (seqOf S f hmono).Limit) : S.Limit :=
  ⟨fun σ => S.bond (f (c σ)) σ (y.1 (c σ)), fun σ ρ h => by
    have e1 : S.bond σ ρ (S.bond (f (c σ)) σ (y.1 (c σ))) = S.bond (f (c σ)) ρ (y.1 (c σ)) :=
      congrFun (S.bond_comp (f (c σ)) σ ρ h (hc σ)) (y.1 (c σ))
    exact e1.trans (seq_key S f hmono y (le_trans h (hc σ)) (hc ρ))⟩

/-- Auxiliary: the homeomorphism between the limit of `S` and the limit of its restriction to `f`. -/
private def seqHomeo {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) (c : Idx → ℕ+)
    (hc : ∀ σ, σ ≤ f (c σ)) : S.Limit ≃ₜ (seqOf S f hmono).Limit where
  toFun := toSeqLimit S f hmono
  invFun := fromSeqLimit S f hmono c hc
  left_inv x := by
    apply Subtype.ext
    funext σ
    exact x.2 (f (c σ)) σ (hc σ)
  right_inv y := by
    apply Subtype.ext
    funext i
    exact (seq_key (ρ := f i) (k1 := c (f i)) (k2 := i) S f hmono y (hc (f i)) le_rfl).trans
      (congrFun (S.bond_self (f i)) (y.1 i))
  continuous_toFun :=
    Continuous.subtype_mk
      (continuous_pi fun i => (continuous_apply (f i)).comp continuous_subtype_val)
      (fun x => (toSeqLimit S f hmono x).2)
  continuous_invFun :=
    Continuous.subtype_mk
      (continuous_pi fun σ =>
        (S.continuous_bond (f (c σ)) σ (hc σ)).comp ((continuous_apply (c σ)).comp continuous_subtype_val))
      (fun y => (fromSeqLimit S f hmono c hc y).2)

/-- Engelking 2.5.D.inverse-sequences-suffice (first claim): for an inverse system over a countable
infinite directed set, there is an inverse sequence whose limit is homeomorphic to the limit of the
given system. The sequence is indexed by a cofinal increasing chain in the index set. -/
theorem exists_inverseSequence_limit_homeomorph
    {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)] [Countable Idx] [Infinite Idx]
    [NoMaxOrder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∃ f : ℕ+ → Idx, StrictMono f ∧ (∀ σ : Idx, ∃ i : ℕ+, σ ≤ f i) ∧
      ∃ S' : InverseSequence (fun i => X (f i)), Nonempty (S.Limit ≃ₜ S'.Limit) := by
  obtain ⟨f, hf, hcof⟩ := exists_strictMono_cofinal_of_countable_infinite_directed (Idx := Idx)
  refine ⟨f, hf, hcof, seqOf S f hf.monotone, ?_⟩
  choose c hc using hcof
  exact ⟨seqHomeo S f hf.monotone c hc⟩

/-- Auxiliary: the sequence `S` reindexed along a monotone map `phi : ℕ+ → ℕ+`, with bonding maps
`π^{φ σ}_{φ ρ}`. -/
private def reindexSeq {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) : InverseSequence (fun i => X (phi i)) where
  bond i j := S.bond (phi i) (phi j)
  continuous_bond _ _ h := S.continuous_bond _ _ (hmono h)
  bond_comp _ _ _ hτ hρ := S.bond_comp _ _ _ (hmono hτ) (hmono hρ)
  bond_self σ := S.bond_self (phi σ)
  directed := pnat_directed

/-- Auxiliary: for a thread `y` of the reindexed sequence, the coordinates `y_i` push down to a common
value in the target index `k` once `k ≤ φ i`, moving up to any larger index. -/
private theorem reindex_step {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (y : ∀ i, X (phi i))
    (hy : ∀ σ ρ : ℕ+, ρ ≤ σ → S.bond (phi σ) (phi ρ) (y σ) = y ρ) {k i m : ℕ+}
    (hki : k ≤ phi i) (him : i ≤ m) :
    S.bond (phi i) k (y i) = S.bond (phi m) k (y m) := by
  rw [← hy m i him]
  exact congrFun (S.bond_comp (phi m) (phi i) k hki (hmono him)) (y m)

/-- Auxiliary: any two indices whose images lie above `k` push down to the same value at `k`. -/
private theorem reindex_key {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (y : ∀ i, X (phi i))
    (hy : ∀ σ ρ : ℕ+, ρ ≤ σ → S.bond (phi σ) (phi ρ) (y σ) = y ρ) {k i j : ℕ+}
    (hki : k ≤ phi i) (hkj : k ≤ phi j) :
    S.bond (phi i) k (y i) = S.bond (phi j) k (y j) :=
  (reindex_step S phi hmono y hy hki (le_max_left i j)).trans
    (reindex_step S phi hmono y hy hkj (le_max_right i j)).symm

/-- Auxiliary: restriction of a thread of `S` to the indices `φ i`. -/
private def toReindexed {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (x : S.Limit) :
    (reindexSeq S phi hmono).Limit :=
  ⟨fun i => x.1 (phi i), fun σ ρ h => x.2 (phi σ) (phi ρ) (hmono h)⟩

/-- Auxiliary: extension of a thread of the reindexed sequence to all indices, using a cofinal choice
`c` with `k ≤ φ (c k)`. -/
private def fromReindexed {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (c : ℕ+ → ℕ+) (hc : ∀ k, k ≤ phi (c k))
    (y : (reindexSeq S phi hmono).Limit) : S.Limit :=
  ⟨fun k => S.bond (phi (c k)) k (y.1 (c k)), fun σ ρ h => by
    have e1 : S.bond σ ρ (S.bond (phi (c σ)) σ (y.1 (c σ))) = S.bond (phi (c σ)) ρ (y.1 (c σ)) :=
      congrFun (S.bond_comp (phi (c σ)) σ ρ h (hc σ)) (y.1 (c σ))
    exact e1.trans (reindex_key S phi hmono y.1 y.2 (le_trans h (hc σ)) (hc ρ))⟩

/-- Auxiliary: the homeomorphism between the limit of `S` and the limit of its reindexing along `φ`. -/
private def reindexHomeo {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (c : ℕ+ → ℕ+) (hc : ∀ k, k ≤ phi (c k)) :
    S.Limit ≃ₜ (reindexSeq S phi hmono).Limit where
  toFun := toReindexed S phi hmono
  invFun := fromReindexed S phi hmono c hc
  left_inv x := by
    apply Subtype.ext
    funext k
    exact x.2 (phi (c k)) k (hc k)
  right_inv y := by
    apply Subtype.ext
    funext i
    exact (reindex_key (k := phi i) (i := c (phi i)) (j := i) S phi hmono y.1 y.2 (hc (phi i)) le_rfl).trans
      (congrFun (S.bond_self (phi i)) (y.1 i))
  continuous_toFun :=
    Continuous.subtype_mk
      (continuous_pi fun i => (continuous_apply (phi i)).comp continuous_subtype_val)
      (fun x => (toReindexed S phi hmono x).2)
  continuous_invFun :=
    Continuous.subtype_mk
      (continuous_pi fun k =>
        (S.continuous_bond (phi (c k)) k (hc k)).comp ((continuous_apply (c k)).comp continuous_subtype_val))
      (fun y => (fromReindexed S phi hmono c hc y).2)

/-- Engelking 2.5.D.inverse-sequences-suffice (second claim): any mapping of an inverse sequence to
another inverse sequence can be replaced by a mapping whose index map is the identity on `ℕ+`. The
source sequence is reindexed along the original index map, and the limit mapping is unchanged under
the induced homeomorphism of the limits. -/
theorem exists_mapping_phi_eq_id
    {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    {Y : ℕ+ → Type w} [∀ i, TopologicalSpace (Y i)]
    (S : InverseSequence X) (T : InverseSequence Y) (F : InverseSystem.Mapping S T) :
    ∃ S' : InverseSequence (fun i => X (F.phi i)),
      ∃ G : InverseSystem.Mapping S' T, G.phi = id ∧
        ∃ h : S.Limit ≃ₜ S'.Limit, ∀ x : S.Limit, G.limitMap (h x) = F.limitMap x := by
  choose c hc using F.phi_cofinal
  refine ⟨reindexSeq S F.phi F.phi_mono,
    ⟨id, monotone_id, fun σ => ⟨σ, le_rfl⟩, F.f, F.f_cont, fun σ' ρ' h => F.comm σ' ρ' h⟩,
    rfl, reindexHomeo S F.phi F.phi_mono c hc, fun x => rfl⟩

end Engelking
