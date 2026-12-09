# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact count and characterization of Onn’s good permutations

## Original statement

    For every positive pair $(m,n)$, determine the number of good rank arrays and characterize them. Prove the following proposed answer.
    
    Write $s=\min(m,n)$ and $t=\max(m,n)$. The number of good arrays is
    
    $$
    N(m,n)=\begin{cases}
    t!, & s=1,\\
    2^{2t-1}, & s=2,\\
    72, & m=n=3,\\
    0, & \text{otherwise}.
    \end{cases}
    $$
    
    A rank array is good exactly when it meets at least one of the following conditions.
    
    - It has one row or one column.
    - It has two rows. There is a unique $k$ with $0\le k\le n$ for which both lists below are strictly increasing. The first list takes the first $k$ bottom-row entries in order and then the first $k$ top-row entries in reverse order. The second list takes the last $n-k$ top-row entries in reverse order and then the last $n-k$ bottom-row entries in order. The endpoints $k=0,n$ are allowed.
    - It has two columns and its transpose satisfies the two-row condition.
    - It is a $3\times3$ array with entries $\begin{pmatrix}a&b&c\\ d&e&f\\ g&h&i\end{pmatrix}$. It satisfies either $g<d<e<b<a$ and $c<f<e<h<i$, or $c<b<e<d<a$ and $g<h<e<f<i$.

## Source or original work

    Shmuel Onn, On Supmodular Matrices, arXiv:2309.07700v1 (14 September 2023), DOI 10.48550/arXiv.2309.07700. Section 2, printed p. 4, the two paragraphs defining goodness and posing the referee’s question immediately before Lemma 2.2.

## Definitions and assumptions

    Let $m,n$ be positive integers. A rank array $\sigma$ is an $m\times n$ array containing each of $1,\ldots,mn$ exactly once. It is good if, in every $2\times2$ square of consecutive rows and columns, the maximum of the four entries lies on the upper-left to lower-right diagonal and the minimum lies on the upper-right to lower-left diagonal. Count each distinct placement of the labels once.
